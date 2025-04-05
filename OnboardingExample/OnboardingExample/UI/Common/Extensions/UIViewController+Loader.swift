//
//  UIViewController+Loader.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

extension UIViewController {
    
    func showActivity() {
        stopActivity()
        DispatchQueue.main.async { [self] in
            let activity: UIActivityIndicatorView = UIActivityIndicatorView(style: .large)
            
            activity.hidesWhenStopped = true
            activity.color = .text
            activity.center = CGPoint(x: view.frame.width/2, y: view.frame.height/2)
            activity.autoresizingMask = [.flexibleLeftMargin, .flexibleTopMargin, .flexibleRightMargin, .flexibleBottomMargin]
            
            view.addSubview(activity)
            view.isUserInteractionEnabled = false
            activity.startAnimating()
        }
    }
    
    func stopActivity() {
        DispatchQueue.main.async { [self] in
            if let activityIndicator: UIView = view.subviews.first(where: { $0 is UIActivityIndicatorView }) {
                view.isUserInteractionEnabled = true
                activityIndicator.removeFromSuperview()
            }
        }
    }
}
