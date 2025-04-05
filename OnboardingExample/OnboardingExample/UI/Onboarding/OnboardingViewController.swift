//
//  OnboardingViewController.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit
import SnapKit

protocol IOnboardingViewController: UIViewController, OnboardingDelegate {
    func setup(with model: OnboardingViewModel)
    func reloadData()
    func goToNextItem()
}

protocol OnboardingDelegate: AnyObject {
    func didChoseOption()
}

final class OnboardingViewController: UIViewController, IOnboardingViewController {

    // Dependencies
    private let presenter: IOnboardingPresenter
    
    // UI elements
    private let titleLabel: UILabel = UILabel()
    private lazy var collectionView: UICollectionView = {
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 8
        layout.minimumInteritemSpacing = 8
        layout.scrollDirection = .horizontal
        let collectionView: UICollectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        return collectionView
    }()
    private let continueButton: BaseButton = BaseButton()

    // MARK: - Initialization

    init(
        presenter: IOnboardingPresenter
    ) {
        self.presenter = presenter

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Life cycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setup()

        presenter.viewDidLoad()
    }

    // MARK: - IOnboardingViewController
    
    func setup(with model: OnboardingViewModel) {
        titleLabel.text = model.title
        continueButton.configure(with: model.continueButtonModel)
    }
    
    func reloadData() {
        collectionView.reloadData()
    }
    
    func goToNextItem() {
        guard let nextIndexPath = makeNextIndexPath() else {
            presenter.showPremium()
            return
        }

        collectionView.scrollToItem(
            at: nextIndexPath,
            at: .centeredHorizontally,
            animated: true
        )
        
        continueButton.isEnabled = false
    }

    // MARK: - Private

    private func setup() {
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.backgroundColor = .background
        setupTitleLabel()
        setupContinueButton()
        setupCollectionView()
    }
    
    private func setupTitleLabel() {
        view.addSubview(titleLabel)
        titleLabel.font = .systemFont(ofSize: 26, weight: .bold)
        titleLabel.textColor = .text
        
        titleLabel.snp.makeConstraints {
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(60)
            $0.leading.equalTo(24)
            $0.centerX.equalToSuperview()
        }
    }
    
    private func setupCollectionView() {
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isScrollEnabled = false
        collectionView.registerCell(ItemCollectionViewCell.self)
        
        collectionView.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(32)
            $0.leading.equalTo(24)
            $0.bottom.equalTo(continueButton.snp.top).offset(-16)
            $0.centerX.equalToSuperview()
        }
    }
    
    private func setupContinueButton() {
        view.addSubview(continueButton)
        continueButton.isEnabled = false
        
        continueButton.snp.makeConstraints {
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-16)
            $0.leading.equalTo(16)
            $0.centerX.equalToSuperview()
            $0.height.equalTo(56)
        }
    }
    
    private func makeNextIndexPath() -> IndexPath? {
        let width = collectionView.bounds.width
        guard width > 0 else { return nil }

        let currentItem = Int(floor(collectionView.contentOffset.x / width))
        let nextItem = currentItem + 1

        guard nextItem < presenter.cellModels.count else { return nil }

        return IndexPath(item: nextItem, section: 0)
    }
}

// MARK: - UICollectionViewDataSource

extension OnboardingViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter.cellModels.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        presenter.cellModels[indexPath.row].createCollectionCell(
            collectionView: collectionView,
            indexPath: indexPath
        )
    }
}

// MARK: - UICollectionViewDelegate, UICollectionViewDelegateFlowLayout

extension OnboardingViewController: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {}
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        .init(
            width: collectionView.frame.width,
            height: collectionView.frame.height
        )
    }
}

// MARK: - OnboardingDelegate
extension OnboardingViewController {
    func didChoseOption() {
        continueButton.isEnabled = true
    }
}
