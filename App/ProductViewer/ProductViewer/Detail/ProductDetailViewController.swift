//
//  ProductDetailViewController.swift
//  ProductViewer
//
//  Created by Nikhil Kumar on 07/08/25.
//  Copyright © 2025 Target. All rights reserved.
//

//
//  Copyright © 2022 Target. All rights reserved.
//

import UIKit
import Combine

final class ProductDetailViewController: UIViewController {
    
    private enum Constants {
        static let displayCellHeight: CGFloat = 500
        static let descriptionCellHeight: CGFloat = 240
        static let sectionTopBottomInset: CGFloat = 8
        static let addToCartHeight: CGFloat = 84
        static let title = "Detail"
    }
    
    private let productDetailViewModel: ProductDetailViewModel
    private var cancellables: Set<AnyCancellable> = []
    
    init(productDetailViewModel: ProductDetailViewModel) {
        self.productDetailViewModel = productDetailViewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let addToCartButton: AddToCartView = {
        let view = AddToCartView()
        view.prepareForAutolayout()
        return view
    }()
    
    private lazy var layout: UICollectionViewLayout = {
        let layout = UICollectionViewCompositionalLayout { sectionIndex, _ in
            enum Section: Int {
                case productDisplay
                case productDescription
            }
            guard let section = Section(rawValue: sectionIndex) else { return nil }
            
            switch section {
            case .productDisplay:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1.0),
                    heightDimension: .estimated(Constants.displayCellHeight)
                )
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1.0),
                    heightDimension: .estimated(Constants.displayCellHeight)
                )
                let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                return NSCollectionLayoutSection(group: group)
                
            case .productDescription:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1.0),
                    heightDimension: .estimated(Constants.descriptionCellHeight)
                )
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1.0),
                    heightDimension: .estimated(Constants.descriptionCellHeight)
                )
                let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = NSDirectionalEdgeInsets(
                    top: Constants.sectionTopBottomInset,
                    leading: 0,
                    bottom: Constants.sectionTopBottomInset,
                    trailing: 0
                )
                return section
            }
        }
        return layout
    }()
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = UIColor.background
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.alwaysBounceVertical = true
        collectionView.dataSource = self
        collectionView.register(ProductDisplayCollectionViewCell.self,
                                 forCellWithReuseIdentifier: ProductDisplayCollectionViewCell.reuseIdentifier)
        collectionView.register(ProductDescriptionCollectionViewCell.self,
                                 forCellWithReuseIdentifier: ProductDescriptionCollectionViewCell.reuseIdentifier)
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .background
        view.addSubview(collectionView)
        view.addSubview(addToCartButton)
        title = Constants.title
        
        NSLayoutConstraint.activate([
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
        
        view.bringSubviewToFront(addToCartButton)
        
        NSLayoutConstraint.activate([
            addToCartButton.topAnchor.constraint(equalTo: collectionView.bottomAnchor),
            addToCartButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            addToCartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            addToCartButton.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            addToCartButton.heightAnchor.constraint(equalToConstant: Constants.addToCartHeight)
        ])
        
        addBindings()
        
        Task { await productDetailViewModel.fetchData() }
        setupCustomBackButton()
    }
    
    private func setupCustomBackButton() {
        let backButton = UIButton(type: .system)
        let backArrowImage = UIImage(systemName: "arrow.left")
        backButton.setImage(backArrowImage, for: .normal)
        backButton.tintColor = .targetRed
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: backButton)
    }

    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    private func addBindings() {
        productDetailViewModel.$items
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in self?.collectionView.reloadData() }
            .store(in: &cancellables)
        
        productDetailViewModel.$showLoader
            .receive(on: RunLoop.main)
            .sink { [weak self] isShowing in
                if isShowing {
                    self?.view.showLoader()
                } else {
                    self?.view.hideLoader()
                }
            }
            .store(in: &cancellables)
    }
}

extension ProductDetailViewController: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        productDetailViewModel.items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        1
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard productDetailViewModel.items.count > indexPath.section else { return UICollectionViewCell() }
        
        switch productDetailViewModel.items[indexPath.section] {
        case .displayCell(let viewData):
            if let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: ProductDisplayCollectionViewCell.reuseIdentifier,
                for: indexPath
            ) as? ProductDisplayCollectionViewCell {
                cell.viewData = viewData
                return cell
            }
        case .detailCell(let viewData):
            if let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: ProductDescriptionCollectionViewCell.reuseIdentifier,
                for: indexPath
            ) as? ProductDescriptionCollectionViewCell {
                cell.viewData = viewData
                return cell
            }
        }
        return UICollectionViewCell()
    }
}

