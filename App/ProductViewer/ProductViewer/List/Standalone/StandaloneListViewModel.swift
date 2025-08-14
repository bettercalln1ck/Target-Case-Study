//
//  StandaloneListViewModel.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import SwiftUI

final class StandaloneListViewModel {
    @Published var items: [StandaloneListItemView.ViewData] = []
    
    @Published var showLoader: Bool = false
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func fetchData() async {
        guard !showLoader else { return }
        showLoader = true
        do {
            let response: ProductList = try await networkService.makeRequest(NetworkService.makeURLRequest(with: Endpoint.deals))
            var items: [StandaloneListItemView.ViewData] = []
            for product in response.products {
                let mutableAttributedString: NSMutableAttributedString = NSMutableAttributedString(string: "\(product.availability)", attributes: [.foregroundColor: UIColor.targetTextGreen, .font: UIFont.small])
                let attributedString: NSAttributedString = NSAttributedString(string: " in aisle \(product.aisle)", attributes: [.foregroundColor: UIColor.textLightGray, .font: UIFont.small])
                mutableAttributedString.append(attributedString)
                items.append(StandaloneListItemView.ViewData(
                    imageUrlString: product.imageURL,
                    title: product.title,
                    price: "\(product.regularPrice.displayString)",
                    discount: "reg. \(product.salePrice?.displayString ?? product.regularPrice.displayString)",
                    onlineText: product.fulfillment,
                    stock: mutableAttributedString,
                    productId: product.id))
            }
            self.items = items
        } catch {
            print(error.localizedDescription)
        }
        showLoader = false
    }
    
    
}
