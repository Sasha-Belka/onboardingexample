//
//  NSAttributedString+Concatenate.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import Foundation

extension NSAttributedString {
    
    static func + (left: NSAttributedString, right: NSAttributedString) -> NSAttributedString {
        let result: NSMutableAttributedString = NSMutableAttributedString()
        result.append(left)
        result.append(right)
        return result
    }
}
