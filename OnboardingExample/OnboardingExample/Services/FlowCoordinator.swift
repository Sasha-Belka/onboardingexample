//
//  FlowCoordinator.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

protocol IFlowCoordinator {
    func start()
}

final class FlowCoordinator: IFlowCoordinator {

    // Dependencies
    private weak var window: UIWindow?
    private let onboardingAssembly: IOnboardingAssembly

    // MARK: - Initialization

    init(
        window: UIWindow,
        onboardingAssembly: IOnboardingAssembly = OnboardingAssembly()
    ) {
        self.window = window
        self.onboardingAssembly = onboardingAssembly
    }

    // MARK: - IFlowCoordinator

    func start() {
        window?.backgroundColor = .white
        window?.makeKeyAndVisible()
        
        switchToOnboarding()
    }

    // MARK: - Private

    private func switchToOnboarding() {
        let controller: UIViewController = onboardingAssembly.assemble()
        switchTo(UINavigationController(rootViewController: controller))
    }
    
    private func switchTo(_ viewController: UIViewController) {
        let snapShot: UIView? = window?.snapshotView(afterScreenUpdates: true)
        if let snapShot: UIView = snapShot {
            window?.addSubview(snapShot)
        }
        dismiss(viewController) { [weak self] in
            self?.window?.rootViewController = viewController
            if let snapShot: UIView = snapShot {
                self?.window?.bringSubviewToFront(snapShot)
                UIView.animate(withDuration: 0.3, animations: {
                    snapShot.layer.opacity = 0
                }, completion: { _ in
                    DispatchQueue.main.async {
                        snapShot.removeFromSuperview()
                    }
                })
            }
        }
    }

    private func dismiss(_ viewController: UIViewController, completion: @escaping () -> Void) {
        if viewController.presentedViewController != nil {
            self.dismiss(viewController, completion: {
                viewController.dismiss(animated: false, completion: {
                    completion()
                })
            })
        } else {
            completion()
        }
    }
}
