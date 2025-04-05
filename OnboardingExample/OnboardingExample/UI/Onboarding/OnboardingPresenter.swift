//
//  OnboardingPresenter.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

protocol OnboardingActions: AnyObject {
    func didTapContinue()
}

protocol IOnboardingPresenter {
    func viewDidLoad()
    func showPremium()
    var cellModels: [CellModel] { get set }
}

final class OnboardingPresenter: IOnboardingPresenter, OnboardingActions {
    
    // Dependencies
    weak var view: IOnboardingViewController?
    private let viewModelFactory: IOnboardingViewModelFactory
    private let onboardingService: IOnboardingService
    private let router: IOnboardingRouter

    // Properties
    var cellModels: [CellModel] = []
    
    // MARK: - Initialization
    
    init(
        viewModelFactory: IOnboardingViewModelFactory,
        onboardingService: IOnboardingService,
        router: IOnboardingRouter
    ) {
        self.viewModelFactory = viewModelFactory
        self.onboardingService = onboardingService
        self.router = router
    }
    
    // MARK: - IOnboardingPresenter
    
    func viewDidLoad() {
        Task {
            await view?.showActivity()
            
            guard let data = try? await onboardingService.getOnboarding() else {
                await view?.stopActivity()
                return
            }

            await MainActor.run { [weak self] in
                guard let self = self, let view = self.view else { return }
                
                self.cellModels = self.viewModelFactory.makeCellModels(
                    onboardingData: data,
                    delegate: view
                )
                
                view.stopActivity()
                
                view.setup(with: self.viewModelFactory.makeViewModel(actions: self))
                view.reloadData()
            }
        }
    }
    
    func showPremium() {
        router.showPremium()
    }
    
    // MARK: - OnboardingActions
    
    func didTapContinue() {
        view?.goToNextItem()
    }
}
