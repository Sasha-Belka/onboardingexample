//
//  OnboardingAssembly.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

protocol IOnboardingAssembly {
    func assemble() -> UIViewController
}

final class OnboardingAssembly: IOnboardingAssembly {
    
    // Dependencies
    
    // MARK: - Initialization
    
    init(
    ) {
    }

    func assemble(
    ) -> UIViewController {
        let router: OnboardingRouter = OnboardingRouter()
        let viewModelFactory: IOnboardingViewModelFactory = OnboardingViewModelFactory()
        let onboardingService: IOnboardingService = OnboardingService()
        let presenter: OnboardingPresenter = OnboardingPresenter(
            viewModelFactory: viewModelFactory,
            onboardingService: onboardingService,
            router: router
        )
        let view: OnboardingViewController = OnboardingViewController(
            presenter: presenter
        )
        presenter.view = view
        router.transitionHandler = view
        return view
    }
}
