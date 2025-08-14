//
//  ProductDisplayCollectionViewCell.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import UIKit

final class ProductDisplayView: UIView {
    
    private enum Constants {
        static let imageCornerRadius: CGFloat = 8
        static let horizontalPadding: CGFloat = 12
        static let trailingPadding: CGFloat = 16
        static let imageTopPadding: CGFloat = 12
        static let titleTopPadding: CGFloat = 20
        static let priceTopPadding: CGFloat = 12
        static let discountLeftSpacing: CGFloat = 4
        static let discountBottomSpacing: CGFloat = -4
        static let onlineSaleTopSpacing: CGFloat = 4
        static let onlineSaleBottomPadding: CGFloat = -8
        static let imageWidth: CGFloat = UIScreen.main.bounds.width - 24
        static let imageHeight: CGFloat = UIScreen.main.bounds.width - 24
    }
    
    private let imageLabel: UIImageView  = {
        let view = UIImageView()
        view.prepareForAutolayout()
        view.layer.cornerRadius = Constants.imageCornerRadius
        view.layer.masksToBounds = true
        return view
    }()
    
    private let titleLabel: UILabel  = {
        let view = UILabel()
        view.prepareForAutolayout()
        view.font = UIFont.Details.title
        view.numberOfLines = 0
        return view
    }()
    
    private let priceLabel: UILabel  = {
        let view = UILabel()
        view.prepareForAutolayout()
        view.font = UIFont.largeBold
        view.textColor = UIColor.redDark
        return view
    }()
    
    private let discountLabel: UILabel = {
        let view = UILabel()
        view.prepareForAutolayout()
        view.font = UIFont.small
        view.textColor = UIColor.grayDarkest
        return view
    }()
    
    private let onlineSaleLabel: UILabel = {
        let view = UILabel()
        view.prepareForAutolayout()
        view.font = UIFont.medium
        view.textColor = UIColor.textLightGray
        return view
    }()
    
    var viewData: ViewData? {
        didSet {
            guard let data = viewData else {
                imageLabel.image = nil
                titleLabel.text = nil
                priceLabel.text = nil
                discountLabel.text = nil
                onlineSaleLabel.text = nil
                return
            }
            imageLabel.setImage(url: URL(string: data.imageUrlString))
            titleLabel.text = data.title
            priceLabel.text = data.priceString
            discountLabel.text = data.discountString
            onlineSaleLabel.text = data.onlineSaleString
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        self.setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupView() {
        addSubview(imageLabel)
        addSubview(titleLabel)
        addSubview(priceLabel)
        addSubview(discountLabel)
        addSubview(onlineSaleLabel)
        
        NSLayoutConstraint.activate([
            imageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding),
            imageLabel.widthAnchor.constraint(equalToConstant: Constants.imageWidth),
            imageLabel.heightAnchor.constraint(equalToConstant: Constants.imageHeight),
            imageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.horizontalPadding),
            imageLabel.topAnchor.constraint(equalTo: topAnchor, constant: Constants.imageTopPadding),
        ])
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding),
            titleLabel.topAnchor.constraint(equalTo: imageLabel.bottomAnchor, constant: Constants.titleTopPadding),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.trailingPadding),
        ])
        
        NSLayoutConstraint.activate([
            priceLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding),
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Constants.priceTopPadding),
        ])
        
        NSLayoutConstraint.activate([
            discountLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: Constants.discountLeftSpacing),
            discountLabel.bottomAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: Constants.discountBottomSpacing),
        ])
        
        NSLayoutConstraint.activate([
            onlineSaleLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: Constants.onlineSaleTopSpacing),
            onlineSaleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding),
            onlineSaleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.onlineSaleBottomPadding),
        ])
    }
}

extension ProductDisplayView {
    
    struct ViewData {
        let imageUrlString: String
        let title: String
        let priceString: String
        let discountString: String
        let onlineSaleString: String
    }
    
}

final class ProductDisplayCollectionViewCell: UICollectionViewCell {
    static let reuseIdentifier = "ProductDisplayCollectionViewCell"
    
    var viewData: ProductDisplayView.ViewData? {
        didSet {
            productDisplayView.viewData = viewData
        }
    }
    
    lazy var productDisplayView: ProductDisplayView = {
        let view = ProductDisplayView()
        view.prepareForAutolayout()
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        addAndPinSubview(contentView)
        
        contentView.addAndPinSubview(productDisplayView)
    }
    
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
}
