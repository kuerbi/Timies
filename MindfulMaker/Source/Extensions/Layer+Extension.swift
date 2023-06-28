//
//  Layer+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

extension CALayer {
    func applyDefaultShadow() {
        shadowColor = UIColor.black.cgColor
        shadowOffset = CGSize(width: 0, height: 3)
        shadowOpacity = 0.2
        shadowRadius = 0
    }
}
