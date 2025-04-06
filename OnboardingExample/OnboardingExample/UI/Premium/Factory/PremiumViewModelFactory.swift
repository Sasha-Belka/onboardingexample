//
//  PremiumViewModelFactory.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

protocol IPremiumViewModelFactory {
    func makeViewModel(
        actions: PremiumActions
    ) -> PremiumViewModel
}

final class PremiumViewModelFactory: IPremiumViewModelFactory {

    // MARK: - IPremiumViewModelFactory
    
    func makeViewModel(
        actions: PremiumActions
    ) -> PremiumViewModel {
        .init(
            backgroundImage: .onboardingPremium,
            title: "Discover all Premium features",
            subtitle: "Try 7 days for free \nthen {0}$6.99{0} per week, auto-renewable",
            startButtonModel: makeStartButtonModel(actions: actions),
            privacyPolicyTitle: makePrivacyPolicyLabel()
        )
    }
    
    // MARK: - Private
    
    private func makeStartButtonModel(
        actions: PremiumActions
    ) -> BaseButtonModel {
        .init(
            title: "Start Now",
            action: { [weak actions] in
                actions?.didTapStart()
            }
        )
    }
    
    private func makePrivacyPolicyLabel() -> NSAttributedString {
        let descriptionString: NSAttributedString = NSAttributedString(
            string: "By continuing you accept our:\n",
            attributes: [
                .font: UIFont.systemFont(ofSize: 12),
                .foregroundColor: UIColor.textDarkGray
            ]
        )
        let termsOfUseString: NSAttributedString = NSAttributedString(
            string: "Terms of Use, ",
            attributes: [
                NSAttributedString.Key.link: NSURL(string: "https://www.youtube.com/watch?v=Q0oIoR9mLwc") as Any,
                .font: UIFont.systemFont(ofSize: 12)
            ]
        )
        let privacyPolicyString: NSAttributedString = NSAttributedString(
            string: "Privacy Policy, ",
            attributes: [
                NSAttributedString.Key.link: NSURL(string: "https://www.youtube.com/watch?v=j-RpvIuazmc") as Any,
                .font: UIFont.systemFont(ofSize: 12)
            ]
        )
        let subscriptionTermsString: NSAttributedString = NSAttributedString(
            string: "Subscription Terms",
            attributes: [
                NSAttributedString.Key.link: NSURL(string: "https://www.youtube.com/watch?v=qr1XJMIziBg") as Any,
                .font: UIFont.systemFont(ofSize: 12)
            ]
        )
        return descriptionString + termsOfUseString + privacyPolicyString + subscriptionTermsString
    }
}
