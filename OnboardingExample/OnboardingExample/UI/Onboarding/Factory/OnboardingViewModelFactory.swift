//
//  OnboardingViewModelFactory.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

protocol IOnboardingViewModelFactory {
    func makeViewModel(
        actions: OnboardingActions
    ) -> OnboardingViewModel
    func makeCellModels(
        onboardingData: OnboardingResponse,
        delegate: OnboardingDelegate?
    ) -> [CellModel]
}

final class OnboardingViewModelFactory: IOnboardingViewModelFactory {

    // MARK: - IOnboardingViewModelFactory
    
    func makeViewModel(
        actions: OnboardingActions
    ) -> OnboardingViewModel {
        .init(
            title: "Let’s setup App for you",
            continueButtonModel: makeContinueButtonModel(
                onboardingActions: actions
            )
        )
    }
    
    func makeCellModels(
        onboardingData: OnboardingResponse,
        delegate: OnboardingDelegate?
    ) -> [CellModel] {
        var cellModels: [ItemCollectionViewCellModel] = []
        
        cellModels = onboardingData.items.map { .init(
            title: $0.question,
            optionsCellModels: makeOptionsTableViewCellModels(
                options: $0.answers),
            onboardingDelegate: delegate
        )
        }
        
        return cellModels
    }
    
    // MARK: - Private
    
    private func makeOptionsTableViewCellModels(
        options: [String]
    ) -> [OptionTableViewCellModel] {
        options.map { .init(title: $0, isSelected: false)}
    }
    
    private func makeContinueButtonModel(
        onboardingActions: OnboardingActions
    ) -> BaseButtonModel {
        .init(
            title: "Continue",
            action: { [weak onboardingActions] in
                onboardingActions?.didTapContinue()
            }
        )
    }
}
