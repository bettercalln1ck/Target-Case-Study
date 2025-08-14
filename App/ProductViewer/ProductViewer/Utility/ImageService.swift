//
//  ImageService.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import UIKit

import UIKit

final class ImageLoader {
    static let shared = ImageLoader()
    
    private let memoryCache = NSCache<NSURL, UIImage>()
    private let fileManager = FileManager.default
    private let diskCacheURL: URL
    private var activeRequests: [ObjectIdentifier: (url: URL, task: URLSessionDataTask)] = [:]
    private let lock = NSLock()
    
    private init() {
        let caches = fileManager.urls(for: .cachesDirectory, in: .userDomainMask).first!
        diskCacheURL = caches.appendingPathComponent("ImageCache", isDirectory: true)
        try? fileManager.createDirectory(at: diskCacheURL, withIntermediateDirectories: true)
    }
    
    func loadImage(from url: URL, for object: AnyObject, completion: @escaping (UIImage?) -> Void) {
        let id = ObjectIdentifier(object)
        
        // Cancel old request if exists
        cancelImageLoad(for: id)
        
        // 1. Memory cache — synchronous
        if let cached = memoryCache.object(forKey: url as NSURL) {
            completion(cached)
            return
        }
        
        // 2. Disk cache — async but concurrent
        DispatchQueue.global(qos: .userInitiated).async {
            if let diskImage = self.loadImageFromDisk(for: url) {
                self.memoryCache.setObject(diskImage, forKey: url as NSURL)
                DispatchQueue.main.async { completion(diskImage) }
                return
            }
            
            // 3. Network fetch — parallel
            let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
                guard let self = self else { return }
                defer { self.removeActiveRequest(for: id) }
                
                if let data = data, let image = UIImage(data: data) {
                    self.memoryCache.setObject(image, forKey: url as NSURL)
                    self.saveImageToDisk(image, for: url)
                    
                    // Verify the URL is still the latest for this object
                    if self.activeRequests[id]?.url == url {
                        DispatchQueue.main.async { completion(image) }
                    }
                } else {
                    DispatchQueue.main.async { completion(nil) }
                }
            }
            
            self.setActiveRequest(for: id, url: url, task: task)
            task.resume()
        }
    }
    
    // MARK: - Private request tracking
    
    private func setActiveRequest(for id: ObjectIdentifier, url: URL, task: URLSessionDataTask) {
        lock.lock(); defer { lock.unlock() }
        activeRequests[id] = (url, task)
    }
    
    private func removeActiveRequest(for id: ObjectIdentifier) {
        lock.lock(); defer { lock.unlock() }
        activeRequests.removeValue(forKey: id)
    }
    
    private func cancelImageLoad(for id: ObjectIdentifier) {
        lock.lock()
        let request = activeRequests.removeValue(forKey: id)
        lock.unlock()
        
        request?.task.cancel()
    }
    
    // MARK: - Disk cache
    
    private func loadImageFromDisk(for url: URL) -> UIImage? {
        let fileURL = diskCacheURL.appendingPathComponent(url.lastPathComponent)
        guard let data = try? Data(contentsOf: fileURL) else { return nil }
        return UIImage(data: data)
    }
    
    private func saveImageToDisk(_ image: UIImage, for url: URL) {
        let fileURL = diskCacheURL.appendingPathComponent(url.lastPathComponent)
        if let data = image.pngData() {
            try? data.write(to: fileURL)
        }
    }
}


extension UIImageView {
    
    func setImage(url: URL?) {
        guard let url = url else {
            self.image = nil
            return
        }
        
        ImageLoader.shared.loadImage(from: url, for: self, completion: { image in
            self.image = image
        })
    }
    
}
