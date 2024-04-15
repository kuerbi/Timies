//
//  UILabel+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import Foundation
import UIKit

extension UILabel {
    func setAttributedTextPreservingFontAndColor(_ attributedText: NSAttributedString) {
        // Get the existing font and color
        let existingFont = self.font
        let existingColor = self.textColor
        
        // Create a mutable copy of the attributed text
        let mutableAttributedString = NSMutableAttributedString(attributedString: attributedText)
        
        // Apply the existing font and color to the entire attributed string
        mutableAttributedString.addAttribute(.font, value: existingFont as Any, range: NSRange(location: 0, length: mutableAttributedString.length))
        mutableAttributedString.addAttribute(.foregroundColor, value: existingColor as Any, range: NSRange(location: 0, length: mutableAttributedString.length))
        
        // Set the modified attributed string to the label
        self.attributedText = mutableAttributedString
    }
}
