//
//  BaseButton.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

struct BaseButtonModel {
    let title: String
    var action: () -> Void
}

final class BaseButton: UIButton {
    
    // MARK: - Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
    }
    
    // MARK: - Public
    
    func configure(with model: BaseButtonModel) {
        setTitle(model.title, for: .normal)
        primaryActionClosure = model.action
        setBackgroundImage(.resizableImage(with: .button), for: .normal)
        setBackgroundImage(.resizableImage(with: .button.withAlphaComponent(0.5)), for: .highlighted)
        setBackgroundImage(.resizableImage(with: .white), for: .disabled)
    }
    
    // MARK: - Private
    
    private func configure() {
        backgroundColor = .clear
        setTitleColor(.white, for: .normal)
        setTitleColor(.textGray, for: .disabled)
        setTitleColor(.textGray.withAlphaComponent(0.5), for: .highlighted)
        titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        layer.cornerRadius = 24
        layer.masksToBounds = true
    }
}
