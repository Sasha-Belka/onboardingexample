//
//  UIImage+Color.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

extension UIImage {

    static func image(with color: UIColor, size: CGSize) -> UIImage? {
        let rect: CGRect = .init(origin: .zero, size: size)
        UIGraphicsBeginImageContext(rect.size)
        let context: CGContext?  =  UIGraphicsGetCurrentContext()
        context?.setFillColor(color.cgColor)
        context?.fill(rect)
        let image: UIImage? = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image
    }

    static func resizableImage(with color: UIColor) -> UIImage? {
        image(with: color, size: .init(width: 1, height: 1))?.resizableImage(withCapInsets: .zero, resizingMode: .stretch)
    }
}
