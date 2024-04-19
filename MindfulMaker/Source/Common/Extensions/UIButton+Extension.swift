//
//  UIButton+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.06.23.
//

import UIKit

extension UIButton {
    func setText(_ text: String?, for state: UIControl.State = .normal) {
        guard let text = text else { return }
        
        if let font = titleLabel?.font {
            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
            ]
            let attributedTitle = NSAttributedString(string: text, attributes: attributes)
            
            setAttributedTitle(attributedTitle, for: state)
        }
    }
}
