//
//  String+.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

extension String {
    func applyAttributedStringWithSelectedFont(
        textMainFont: UIFont,
        textSelectedFont: UIFont,
        textMainColor: UIColor,
        textSelectedColor: UIColor
    ) -> NSMutableAttributedString {
        
        let mark = "{0}"
        let attributedString = NSMutableAttributedString(string: self, attributes: [
            NSAttributedString.Key.font: textMainFont,
            NSAttributedString.Key.foregroundColor: textMainColor
        ])
        var currentMatchIndex = 0
        
        do {
            let pattern = "\\{0\\}(.*?)\\{0\\}"
            let regex = try NSRegularExpression(pattern: pattern)
            let matches = regex.matches(in: self, range: NSRange(self.startIndex..., in: self))
            
            for match in matches {
                // Find the shift of text after delete mark items
                let textShift = currentMatchIndex * mark.count * 2
                
                // Find a range of text that need to update
                let range = NSRange(
                    location: match.range.location + mark.count - textShift,
                    length: match.range.length - mark.count * 2
                )
                attributedString.addAttribute(
                    NSAttributedString.Key.font,
                    value: textSelectedFont,
                    range: range
                )
                
                attributedString.addAttribute(
                    NSAttributedString.Key.foregroundColor,
                    value: textSelectedColor,
                    range: range
                )
                
                // Remove the mark items
                attributedString.replaceCharacters(
                    in: NSRange(
                        location: match.range.location - textShift,
                        length: mark.count
                    ),
                    with: ""
                )
                attributedString.replaceCharacters(
                    in: NSRange(
                        location: match.range.location + match.range.length - mark.count * 2 - textShift,
                        length: mark.count
                    ),
                    with: ""
                )
                
                currentMatchIndex += 1
            }
        } catch {
            print(error)
        }
        
        return attributedString
    }
}
