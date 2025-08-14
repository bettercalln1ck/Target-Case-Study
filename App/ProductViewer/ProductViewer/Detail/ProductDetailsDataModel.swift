//
//  ProductDataModel.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import Foundation

struct ProductDetails: Codable {
    let id: Int
    let title: String
    let aisle: String
    let description: String
    let imageUrl: String
    let regularPrice: Price
    let salePrice: Price?
    let fulfillment: String
    let availability: String
    
    enum CodingKeys: String, CodingKey {
        case id, title, aisle, description, fulfillment, availability
        case imageUrl = "image_url"
        case regularPrice = "regular_price"
        case salePrice = "sale_price"
    }
}
