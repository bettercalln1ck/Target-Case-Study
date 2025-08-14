//
//  Endpoint.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import Foundation

//https://api.target.com/mobile_case_study_deals/v1/deals


struct Endpoint {
    
    static let deals = URL(string: "https://api.target.com/mobile_case_study_deals/v1/deals")!
    
    static let productDetails: (String) -> URL = { productId in
        let urlString = "https://api.target.com/mobile_case_study_deals/v1/deals/\(productId)"
        return URL(string: urlString)!
    }
    
}   
