//
//  AppDelegate.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    var flowCoordinator: IFlowCoordinator?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        let window: UIWindow = UIWindow(frame: UIScreen.main.bounds)
        self.window = window
        
        Task {
            await SubscriptionService.shared.requestProducts()
            await SubscriptionService.shared.updateSubscriptionStatus()
        }
        
        SubscriptionService.shared.startTransactionListener()
        
        flowCoordinator = FlowCoordinator(window: window)
        flowCoordinator?.start()
        
        return true
    }


}

