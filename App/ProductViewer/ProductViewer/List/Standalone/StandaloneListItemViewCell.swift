//
//  Copyright © 2022 Target. All rights reserved.
//

import UIKit

final class StandaloneListItemView: UIView {
    
    private enum Constants {
        static let cornerRadius: CGFloat = 8
        static let productImageSize: CGFloat = 140
        
        static let productImageLeading: CGFloat = 12
        static let productImageTop: CGFloat = 12
        static let productImageBottom: CGFloat = -12
        
        static let priceLabelLeading: CGFloat = 12
        static let priceLabelTop: CGFloat = 16
        
        static let discountLabelLeading: CGFloat = 4
        static let discountLabelBottom: CGFloat = -4
        
        static let onlineLabelLeading: CGFloat = 12
        static let onlineLabelTop: CGFloat = 2
        
        static let titleLabelLeading: CGFloat = 12
        static let titleLabelTop: CGFloat = 8
        static let titleLabelTrailing: CGFloat = -16
        
        static let stockLabelLeading: CGFloat = 12
        static let stockLabelTop: CGFloat = 8
    }
    
    private let productImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let priceLabel: UILabel = {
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

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.prepareForAutolayout()
        label.textColor = .black
        label.numberOfLines = 3
        return label
    }()
    
    private let onlineLabel: UILabel = {
        let label = UILabel()
        label.prepareForAutolayout()
        label.font = UIFont.small
        label.textColor = UIColor.textLightGray
        return label
    }()
    
    private let stockLabel: UILabel = {
        let label = UILabel()
        label.prepareForAutolayout()
        label.font = UIFont.small
        return label
    }()
    
    var viewData: ViewData? {
        didSet {
            guard let viewData = viewData else {
                productImage.image = nil
                priceLabel.text = nil
                discountLabel.text = nil
                titleLabel.text = nil
                onlineLabel.text = nil
                stockLabel.attributedText = nil
                return
            }
            productImage.setImage(url: URL(string: viewData.imageUrlString))
            priceLabel.text = viewData.price
            discountLabel.text = viewData.discount
            titleLabel.text = viewData.title
            onlineLabel.text = viewData.onlineText
            stockLabel.attributedText = viewData.stock
        }
    }
    
    init() {
        super.init(frame: .zero)
        
        translatesAutoresizingMaskIntoConstraints = false
        backgroundColor = .white
        
        addSubview(productImage)
        addSubview(titleLabel)
        addSubview(priceLabel)
        addSubview(discountLabel)
        addSubview(onlineLabel)
        addSubview(stockLabel)
        
        productImage.layer.cornerRadius = Constants.cornerRadius
        productImage.layer.masksToBounds = true
        
        NSLayoutConstraint.activate([
            productImage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.productImageLeading),
            productImage.topAnchor.constraint(equalTo: topAnchor, constant: Constants.productImageTop),
            productImage.heightAnchor.constraint(equalToConstant: Constants.productImageSize),
            productImage.widthAnchor.constraint(equalToConstant: Constants.productImageSize),
            productImage.bottomAnchor.constraint(equalTo: bottomAnchor, constant: Constants.productImageBottom)
        ])
        
        NSLayoutConstraint.activate([
            priceLabel.leadingAnchor.constraint(equalTo: productImage.trailingAnchor, constant: Constants.priceLabelLeading),
            priceLabel.topAnchor.constraint(equalTo: topAnchor, constant: Constants.priceLabelTop)
        ])
        
        NSLayoutConstraint.activate([
            discountLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: Constants.discountLabelLeading),
            discountLabel.bottomAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: Constants.discountLabelBottom)
        ])
        
        NSLayoutConstraint.activate([
            onlineLabel.leadingAnchor.constraint(equalTo: productImage.trailingAnchor, constant: Constants.onlineLabelLeading),
            onlineLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: Constants.onlineLabelTop)
        ])
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: productImage.trailingAnchor, constant: Constants.titleLabelLeading),
            titleLabel.topAnchor.constraint(equalTo: onlineLabel.bottomAnchor, constant: Constants.titleLabelTop),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: Constants.titleLabelTrailing)
        ])
        
        NSLayoutConstraint.activate([
            stockLabel.leadingAnchor.constraint(equalTo: productImage.trailingAnchor, constant: Constants.stockLabelLeading),
            stockLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: Constants.stockLabelTop)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension StandaloneListItemView {
    
    struct ViewData {
        let imageUrlString: String
        let title: String
        let price: String
        let discount: String?
        let onlineText: String
        let stock: NSAttributedString
        let productId: Int
    }
}

class StandaloneListItemViewCell: UICollectionViewCell {
    static let reuseIdentifier = "StandaloneListItemViewCell"
    
    var viewData: StandaloneListItemView.ViewData? {
        didSet {
            listItemView.viewData = viewData
        }
    }
    
    lazy var listItemView: StandaloneListItemView = {
        let view = StandaloneListItemView()
        view.prepareForAutolayout()
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        addAndPinSubview(contentView)
        
        contentView.addAndPinSubview(listItemView)
    }
    
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
}
