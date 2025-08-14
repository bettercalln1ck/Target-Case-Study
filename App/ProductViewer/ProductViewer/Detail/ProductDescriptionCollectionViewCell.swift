//
//  ProductDescriptionCollectionViewCell.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import UIKit

final class ProductDescriptionCell: UIView {
    
    // MARK: - Constants
    private enum Constants {
        static let titleTopPadding: CGFloat = 16
        static let horizontalPadding: CGFloat = 12
        static let descriptionTopPadding: CGFloat = 20
        static let descriptionBottomPadding: CGFloat = -8
    }

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.prepareForAutolayout()
        label.font = UIFont.Details.emphasis
        label.textColor = UIColor.grayDarkest
        label.numberOfLines = 0
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.prepareForAutolayout()
        label.font = UIFont.Details.copy2
        label.textColor = UIColor.grayMedium
        label.numberOfLines = 0
        return label
    }()
    
    var viewData: ViewData? {
        didSet {
            guard let viewData = viewData else {
                titleLabel.text = nil
                descriptionLabel.text = nil
                return
            }
            titleLabel.text = viewData.title
            descriptionLabel.text = viewData.description
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .white
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView() {
        addSubview(titleLabel)
        addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: Constants.titleTopPadding),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding)
        ])
        
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Constants.descriptionTopPadding),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.horizontalPadding),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.horizontalPadding),
            descriptionLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.descriptionBottomPadding)
        ])
    }
}

extension ProductDescriptionCell {
    
    struct ViewData {
        let title: String
        let description: String
    }
}

final class ProductDescriptionCollectionViewCell: UICollectionViewCell {
    
    private let productDescriptionView: ProductDescriptionCell = {
        let view = ProductDescriptionCell()
        view.prepareForAutolayout()
        return view
    }()
    
    static let reuseIdentifier = "ProductDescriptionCollectionViewCell"
    
    var viewData: ProductDescriptionCell.ViewData? {
        didSet {
            productDescriptionView.viewData = viewData
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        addAndPinSubview(contentView)
        
        contentView.addAndPinSubview(productDescriptionView)
    }
    
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
}
