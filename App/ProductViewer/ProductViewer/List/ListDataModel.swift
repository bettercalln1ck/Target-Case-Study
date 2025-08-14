//
//  ListDataModel.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 06/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import Foundation


struct Product: Codable {
    let id: Int
    let title: String
    let aisle: String
    let description: String
    let imageURL: String
    let regularPrice: Price
    let salePrice: Price?
    let fulfillment: String
    let availability: String
    
    enum CodingKeys: String, CodingKey {
        case id, title, aisle, description
        case imageURL = "image_url"
        case regularPrice = "regular_price"
        case salePrice = "sale_price"
        case fulfillment, availability
    }
}

struct Price: Codable {
    let amountInCents: Int
    let currencySymbol: String
    let displayString: String
    
    enum CodingKeys: String, CodingKey {
        case amountInCents = "amount_in_cents"
        case currencySymbol = "currency_symbol"
        case displayString = "display_string"
    }
}

struct ProductList: Codable {
    let products: [Product]
}
