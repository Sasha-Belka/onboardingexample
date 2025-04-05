//
//  OptionTableViewCell.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

struct OptionTableViewCellModel: CellModel {
    var cellClass: AnyClass = OptionTableViewCell.self
    let title: String
    var isSelected: Bool
}

final class OptionTableViewCell: UITableViewCell, BaseTableViewCell {
    
    // UI elements
    private let containerView: UIView = UIView()
    private let titleLabel: UILabel = UILabel()

    // MARK: - Init
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(with model: CellModel) {
        guard let model = model as? OptionTableViewCellModel else { return }
        titleLabel.text = model.title
        containerView.backgroundColor = model.isSelected ? .selected : .white
        titleLabel.textColor = model.isSelected ? .white : .black
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        containerView.addShadow()
    }

    // MARK: - Private

    private func setup() {
        backgroundColor = .clear
        selectionStyle = .none
        setupContainerView()
        setupTitleLabel()
    }
    
    private func setupContainerView() {
        contentView.addSubview(containerView)
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 16
        containerView.snp.makeConstraints {
            $0.top.equalTo(12)
            $0.centerX.bottom.leading.equalToSuperview()
        }
    }
    
    private func setupTitleLabel() {
        containerView.addSubview(titleLabel)
        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        titleLabel.numberOfLines = 0
        
        titleLabel.snp.makeConstraints {
            $0.top.leading.equalTo(16)
            $0.centerX.centerY.equalToSuperview()
        }
    }
}
