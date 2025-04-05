//
//  OnboardingRouter.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import Foundation
import UIKit

protocol IOnboardingRouter {
    func showPremium()
}

final class OnboardingRouter: IOnboardingRouter {

    // Dependencies
    weak var transitionHandler: UIViewController?
    private let premiumAssembly: IPremiumAssembly
    
    // MARK: - Initialization
    
    init(
        premiumAssembly: IPremiumAssembly = PremiumAssembly()
    ) {
        self.premiumAssembly = premiumAssembly
    }

    // MARK: - IOnboardingRouter
    
    func showPremium() {
        let view: UIViewController = premiumAssembly.assemble()
        view.modalPresentationStyle = .fullScreen
        transitionHandler?.present(view, animated: true)
    }
}

