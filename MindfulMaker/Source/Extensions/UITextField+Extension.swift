//
//  UITextField+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 07.07.23.
//

import UIKit

// TODO: This is just for the TextFields in the GeneralBox maybe we should use a class instead of an extension
extension UITextField {
    func setPlaceholder(string: String, color: UIColor) {
        let font = UIFont.systemFont(ofSize: 16.0)

        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: color
        ]
        
        let attributedString: NSAttributedString = NSAttributedString(
            string: string,
            attributes: attributes
        )
        
        attributedPlaceholder = attributedString
    }
    
    func setTextColor(_ color: UIColor) {
        let font = UIFont.systemFont(ofSize: 16.0)
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: color
        ]
        
        let attributedString: NSAttributedString = NSAttributedString(
            string: text ?? "",
            attributes: attributes
        )
        
        attributedText = attributedString
    }
}
