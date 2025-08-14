//
//  ProductDetailViewModel.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import Foundation

enum ProductDetailItem {
    case displayCell(ProductDisplayView.ViewData)
    case detailCell(ProductDescriptionCell.ViewData)
}

final class ProductDetailViewModel {
    @Published var items: [ProductDetailItem] = []
    
    private let networkService: NetworkServiceProtocol
    private let productId: String
    
    @Published var showLoader: Bool = false
    
    init(networkService: NetworkServiceProtocol, productId: String) {
        self.networkService = networkService
        self.productId = productId
    }
    
    func fetchData() async {
        guard !showLoader else { return }
        showLoader = true
        do {
            let response: ProductDetails = try await networkService.makeRequest(NetworkService.makeURLRequest(with: Endpoint.productDetails(productId)))
            let displayCellViewModel: ProductDisplayView.ViewData = ProductDisplayView.ViewData(
                imageUrlString: response.imageUrl,
                title: response.title,
                priceString: response.regularPrice.displayString,
                discountString: "reg. \(response.salePrice?.displayString ?? response.regularPrice.displayString)" ,
                onlineSaleString: response.fulfillment
                )
            let detailCellViewModel: ProductDescriptionCell.ViewData = ProductDescriptionCell.ViewData(
                title: "Product Details" ,description: response.description
            )
            
            self.items = [.displayCell(displayCellViewModel), .detailCell(detailCellViewModel)]
        } catch {
            print(error.localizedDescription)
        }
        showLoader = false
    }
    
    
}
