//
//  Copyright © 2022 Target. All rights reserved.
//

import UIKit
import Combine

final class StandaloneListViewController: UIViewController {
    
    private enum Constants {
        static let itemEstimatedHeight: CGFloat = 164
        static let interGroupSpacing: CGFloat = 8
        static let backgroundColor: UIColor = .background
        static let navigationBarBackgroundColor: UIColor = .white
        static let title: String = "List"
    }
    
    private let standaloneViewModel: StandaloneListViewModel
    private var cancellables: Set<AnyCancellable> = []
    
    init(standaloneViewModel: StandaloneListViewModel) {
        self.standaloneViewModel = standaloneViewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var layout: UICollectionViewLayout = {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(Constants.itemEstimatedHeight)
        )
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .estimated(Constants.itemEstimatedHeight)
        )
        
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: groupSize,
            subitems: [item]
        )
        
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = Constants.interGroupSpacing
        
        return UICollectionViewCompositionalLayout(section: section)
    }()
    
    private lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        
        collectionView.backgroundColor = Constants.backgroundColor
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.alwaysBounceVertical = true
        collectionView.dataSource = self
        collectionView.delegate = self
        
        collectionView.register(
            StandaloneListItemViewCell.self,
            forCellWithReuseIdentifier: StandaloneListItemViewCell.reuseIdentifier
        )
        
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(collectionView)
        title = Constants.title
        
        view.addAndPinSubview(collectionView)
        
        addBindings()
        
        Task {
            await standaloneViewModel.fetchData()
        }
        
        setupNavigationBarAppearance()
    }
    
    private func setupNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = Constants.navigationBarBackgroundColor
        
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
    }
    
    private func addBindings() {
        standaloneViewModel.$items
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.collectionView.reloadData()
            }
            .store(in: &cancellables)
        
        standaloneViewModel.$showLoader
            .receive(on: RunLoop.main)
            .sink { [weak self] isShowing in
                isShowing ? self?.view.showLoader() : self?.view.hideLoader()
            }
            .store(in: &cancellables)
    }
}

extension StandaloneListViewController: UICollectionViewDelegate {
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        let viewModel = ProductDetailViewModel(networkService: NetworkService(), productId: "\(self.standaloneViewModel.items[indexPath.row].productId)")
        let viewController = ProductDetailViewController(productDetailViewModel: viewModel)
        self.navigationController?.pushViewController(viewController, animated: true)
    }
}

extension StandaloneListViewController: UICollectionViewDataSource {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return standaloneViewModel.items.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        guard
            standaloneViewModel.items.count > indexPath.row,
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: StandaloneListItemViewCell.reuseIdentifier,
                for: indexPath
            ) as? StandaloneListItemViewCell
        else {
            return UICollectionViewCell()
        }
        
        cell.viewData = self.standaloneViewModel.items[indexPath.row]
        
        return cell
    }
}

