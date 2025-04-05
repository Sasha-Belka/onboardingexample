//
//  ItemCollectionViewCell.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

struct ItemCollectionViewCellModel: CellModel {
    var cellClass: AnyClass = ItemCollectionViewCell.self
    let title: String
    let optionsCellModels: [OptionTableViewCellModel]
    let onboardingDelegate: OnboardingDelegate?
}

final class ItemCollectionViewCell: UICollectionViewCell, BaseCollectionViewCell {
    
    // UI elements
    private let titleLabel: UILabel = UILabel()
    private let itemsTableView: UITableView = UITableView()
    
    // Properties
    
    private var cellModels: [OptionTableViewCellModel] = []
    private weak var delegate: OnboardingDelegate?
    
    // MARK: - Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)

        setup()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: CellModel) {
        guard let model = model as? ItemCollectionViewCellModel else { return }
        titleLabel.text = model.title
        cellModels = model.optionsCellModels
        delegate = model.onboardingDelegate
        itemsTableView.reloadData()
    }

    // MARK: - Private

    private func setup() {
        backgroundColor = .clear
        setupTitleLabel()
        setupTableView()
    }
    
    private func setupTitleLabel() {
        contentView.addSubview(titleLabel)
        titleLabel.textColor = .text
        titleLabel.font = .systemFont(ofSize: 20, weight: .semibold)
        
        titleLabel.snp.makeConstraints {
            $0.top.leading.equalToSuperview()
        }
    }
    
    private func setupTableView() {
        contentView.addSubview(itemsTableView)
        itemsTableView.delegate = self
        itemsTableView.dataSource = self
        itemsTableView.backgroundColor = .clear
        itemsTableView.showsVerticalScrollIndicator = false
        itemsTableView.separatorStyle = .none
        itemsTableView.registerCell(OptionTableViewCell.self)
        
        itemsTableView.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(20)
            $0.leading.centerX.bottom.equalToSuperview()
        }
    }
}

// MARK: - UITableViewDataSource
extension ItemCollectionViewCell: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cellModels.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return cellModels[indexPath.row].createCell(
            tableView: tableView,
            indexPath: indexPath
        )
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

// MARK: - UITableViewDelegate
extension ItemCollectionViewCell: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        cellModels = cellModels.map { .init(title: $0.title, isSelected: $0.title == cellModels[indexPath.row].title )}
        tableView.reloadData()
        delegate?.didChoseOption()
    }
}
