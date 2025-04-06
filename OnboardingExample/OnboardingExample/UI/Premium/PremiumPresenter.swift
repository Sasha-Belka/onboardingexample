//
//  PremiumPresenter.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit
import Combine

protocol PremiumActions: AnyObject {
    func didTapStart()
}

protocol IPremiumPresenter {
    func viewDidLoad()
}

final class PremiumPresenter: IPremiumPresenter, PremiumActions {
    
    // Dependencies
    weak var view: IPremiumViewController?
    private let viewModelFactory: IPremiumViewModelFactory = PremiumViewModelFactory()
    private let onboardingService: IOnboardingService = OnboardingService()
    private let router: IPremiumRouter
    
    // Properties
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    
    init(
        router: IPremiumRouter
    ) {
        self.router = router
    }
    
    // MARK: - IPremiumPresenter
    
    func viewDidLoad() {
        view?.setup(with: viewModelFactory.makeViewModel(actions: self))
        observeErrors()
    }
    
    // MARK: - PremiumActions
    
    func didTapStart() {
        guard let subscription = SubscriptionService.shared.availableSubscriptions.first else { return }
        Task {
            await view?.showActivity()
            await SubscriptionService.shared.purchase(subscription)
            await view?.stopActivity()
        }
    }
    
    // MARK: - Private
    
    private func observeErrors() {
        SubscriptionService.shared.$errorMessage
            .receive(on: DispatchQueue.main)
            .sink { [weak self] message in
                guard let message = message else { return }
                self?.view?.showError(message, title: "Error")
            }
            .store(in: &cancellables)
    }
}
