//
//  ReusableLoader.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 08/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import UIKit

extension UIView {
    private static var activityIndicatorTag = 999
    
    func showLoader() {
        // Check if a loader is already present
        if let existingLoader = self.viewWithTag(UIView.activityIndicatorTag) as? UIActivityIndicatorView {
            existingLoader.startAnimating()
            return
        }
        
        let activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.tag = UIView.activityIndicatorTag
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.color = .gray
        
        self.addSubview(activityIndicator)
        
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: self.centerYAnchor)
        ])
        
        activityIndicator.startAnimating()
    }
    
    func hideLoader() {
        if let activityIndicator = self.viewWithTag(UIView.activityIndicatorTag) as? UIActivityIndicatorView {
            activityIndicator.stopAnimating()
            activityIndicator.removeFromSuperview()
        }
    }
}
