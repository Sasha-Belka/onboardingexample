//
//  PremiumAssembly.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

protocol IPremiumAssembly {
    func assemble() -> UIViewController
}

final class PremiumAssembly: IPremiumAssembly {
    
    // Dependencies
    
    // MARK: - Initialization
    
    init(
    ) {
    }

    func assemble(
    ) -> UIViewController {
        let router: PremiumRouter = PremiumRouter()
        let presenter: PremiumPresenter = PremiumPresenter(
            router: router
        )
        let view: PremiumViewController = PremiumViewController(
            presenter: presenter
        )
        presenter.view = view
        router.transitionHandler = view
        return view
    }
}
