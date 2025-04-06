//
//  PremiumViewController.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit
import SnapKit

protocol IPremiumViewController: UIViewController {
    func setup(with model: PremiumViewModel)
    func showError(_ message: String, title: String)
}

final class PremiumViewController: UIViewController, IPremiumViewController {

    // Dependencies
    private let presenter: IPremiumPresenter
    
    // UI elements
    private let backgroundImageView: UIImageView = UIImageView()
    private let closeButton: UIButton = UIButton(type: .system)
    private let titleLabel: UILabel = UILabel()
    private let subtitleLabel: UILabel = UILabel()
    private let startButton: BaseButton = BaseButton()
    private let policyTextView: UITextView = UITextView()

    // MARK: - Initialization

    init(
        presenter: IPremiumPresenter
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
    
    func setup(with model: PremiumViewModel) {
        startButton.configure(with: model.startButtonModel)
        backgroundImageView.image = model.backgroundImage
        titleLabel.text = model.title
        subtitleLabel.attributedText = model.subtitle.applyAttributedStringWithSelectedFont(
            textMainFont: .systemFont(ofSize: 16, weight: .medium),
            textSelectedFont: .systemFont(ofSize: 16, weight: .bold),
            textMainColor: .textDarkGray,
            textSelectedColor: .text
        )
        policyTextView.attributedText = model.privacyPolicyTitle
        policyTextView.textAlignment = .center
    }
    
    func showError(_ message: String, title: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .default))
        present(alert, animated: true)
    }

    // MARK: - Private

    private func setup() {
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.backgroundColor = .background
        setupBackgroundImage()
        setupCloseButton()
        setupTitleLabel()
        setupSubtitleLabel()
        setupPrivacyPolicyLabel()
        setupStartButton()
    }
    
    private func setupBackgroundImage() {
        view.addSubview(backgroundImageView)
        backgroundImageView.contentMode = .scaleAspectFill
        
        backgroundImageView.snp.makeConstraints {
            $0.top.leading.centerX.equalToSuperview()
            $0.height.equalTo(406)
        }
    }
    
    private func setupCloseButton() {
        view.addSubview(closeButton)
        closeButton.setImage(.icClose, for: .normal)
        closeButton.tintColor = .text
        closeButton.primaryActionClosure = { self.dismiss(animated: true ) }
        
        closeButton.snp.makeConstraints {
            $0.size.equalTo(24)
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(10)
            $0.trailing.equalTo(-16)
        }
    }
    
    private func setupTitleLabel() {
        view.addSubview(titleLabel)
        titleLabel.font = .systemFont(ofSize: 32, weight: .bold)
        titleLabel.textColor = .text
        titleLabel.numberOfLines = 0
        
        titleLabel.snp.makeConstraints {
            $0.top.equalTo(backgroundImageView.snp.bottom).offset(40)
            $0.leading.equalTo(24)
            $0.centerX.equalToSuperview()
        }
    }
    
    private func setupSubtitleLabel() {
        view.addSubview(subtitleLabel)
        subtitleLabel.numberOfLines = 0
        
        subtitleLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(16)
            $0.leading.equalTo(24)
            $0.centerX.equalToSuperview()
        }
    }
    
    private func setupStartButton() {
        view.addSubview(startButton)
        
        startButton.snp.makeConstraints {
            $0.bottom.equalTo(policyTextView.snp.top).offset(-20)
            $0.leading.equalTo(16)
            $0.centerX.equalToSuperview()
            $0.height.equalTo(56)
        }
    }
    
    private func setupPrivacyPolicyLabel() {
        let linkAttributes: [NSAttributedString.Key: Any] = [
            NSAttributedString.Key.foregroundColor: UIColor.linkBlue
        ]
        policyTextView.linkTextAttributes = linkAttributes
        policyTextView.backgroundColor = .clear
        policyTextView.sizeToFit()
        policyTextView.isEditable = false
        policyTextView.isScrollEnabled = false
        policyTextView.textContainerInset = .zero
        view.addSubview(policyTextView)
        policyTextView.snp.makeConstraints {
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
            $0.leading.equalTo(24)
            $0.centerX.equalToSuperview()
        }
    }
}
