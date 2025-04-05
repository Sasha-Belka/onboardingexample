//
//  UIView+Shadow.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

extension UIView {
    func addShadow(
        color: UIColor = .shadow,
        opacity: Float = 0.1,
        offset: CGSize = CGSize(width: 0, height: 1),
        radius: CGFloat = 7,
        cornerRadius: CGFloat? = nil
    ) {
        self.layer.shadowColor = color.cgColor
        self.layer.shadowOpacity = opacity
        self.layer.shadowOffset = offset
        self.layer.shadowRadius = radius
        
        if let cornerRadius = cornerRadius {
            self.layer.cornerRadius = cornerRadius
        }
        
        self.layer.masksToBounds = false
        self.layer.shadowPath = UIBezierPath(
            roundedRect: bounds,
            cornerRadius: self.layer.cornerRadius
        ).cgPath
    }
}
