//
//  NetworkService.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 06/08/25.
    //  Copyright © 2025 Target. All rights reserved.
//

import Foundation

enum HTTPMethod: String {
    case get
    case post
}

protocol NetworkServiceProtocol {
    func makeRequest<T: Decodable>(_ urlRequest: URLRequest) async throws -> T
}

final class NetworkService: NetworkServiceProtocol {    
    func makeRequest<T: Decodable>(_ urlRequest: URLRequest) async throws -> T {
        do {
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            
            if let httpResponse = response as? HTTPURLResponse {
                switch httpResponse.statusCode {
                case 200..<300:
                    break // OK
                case 400..<500:
                    throw NetworkError.clientError(httpResponse.statusCode)
                case 500..<600:
                    throw NetworkError.serverError(httpResponse.statusCode)
                default:
                    throw NetworkError.other(
                        NSError(domain: "UnexpectedHTTPStatus", code: httpResponse.statusCode)
                    )
                }
            }
            
            do {
                return try JSONDecoder().decode(T.self, from: data)
            } catch _ as DecodingError {
                throw NetworkError.decodingFailed
            }
            
        } catch let urlError as URLError {
            throw NetworkError.other(urlError)
        } catch {
            throw NetworkError.other(error)
        }
    }
}

extension NetworkService {
    
    static func makeURLRequest(
        with url: URL,
        method: HTTPMethod = .get,
        headers: [String: String] = [:],
        body: Data? = nil
    ) -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.allHTTPHeaderFields = headers
        return urlRequest
    }
}

extension NetworkService {
    
    enum NetworkError: Error {
        case invalidURL
        case decodingFailed
        case serverError(Int)
        case clientError(Int)
        case other(Error)
    }
}
