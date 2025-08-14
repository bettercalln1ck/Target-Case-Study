//
//  AddToCartView.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 08/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

import UIKit

final class AddToCartView: UIView {
    
    private enum Constants {
        static let cornerRadius: CGFloat = 4
        static let containerCornerRadius: CGFloat = 16
        static let horizontalPadding: CGFloat = 16
        static let topPadding: CGFloat = 16
        static let bottomPadding: CGFloat = 24
        static let buttonHeight: CGFloat = 44
        static let borderWidth: CGFloat = 1
        static let borderColor: UIColor = .lightGray
    }
    
    private let addToCartButton: UIButton = {
        let button = UIButton(type: .system)
        button.prepareForAutolayout()
        button.setTitle("Add to Cart", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.Details.title
        button.backgroundColor = UIColor.targetRed
        button.layer.cornerRadius = Constants.cornerRadius
        button.layer.masksToBounds = true
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        applyShadowAndBorder()
    }
    
    private func setupView() {
        self.prepareForAutolayout()
        self.backgroundColor = .white
        
        self.addSubview(addToCartButton)
        
        NSLayoutConstraint.activate([
            addToCartButton.topAnchor.constraint(equalTo: self.topAnchor, constant: Constants.topPadding),
            addToCartButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: Constants.horizontalPadding),
            addToCartButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -Constants.horizontalPadding),
            addToCartButton.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -Constants.bottomPadding),
            addToCartButton.heightAnchor.constraint(equalToConstant: Constants.buttonHeight)
        ])
    }
    
    private func applyShadowAndBorder() {
        let path = UIBezierPath(
            roundedRect: bounds,
            byRoundingCorners: [.topLeft, .topRight],
            cornerRadii: CGSize(width: Constants.containerCornerRadius, height: Constants.containerCornerRadius)
        )
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = path.cgPath
        layer.mask = maskLayer
        
        // Border layer
        let borderLayer = CAShapeLayer()
        borderLayer.path = path.cgPath
        borderLayer.strokeColor = Constants.borderColor.cgColor
        borderLayer.fillColor = UIColor.clear.cgColor
        borderLayer.lineWidth = Constants.borderWidth
        
        // Remove any old border layers to avoid duplication
        layer.sublayers?.filter { $0 is CAShapeLayer && $0.name == "borderLayer" }.forEach { $0.removeFromSuperlayer() }
        borderLayer.name = "borderLayer"
        layer.addSublayer(borderLayer)
    }
}
