//
//  UIView+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import UIKit

extension UIView {
    func copyConstraints(from sourceView: UIView) {
        for constraint in sourceView.constraints {
            let firstItem = constraint.firstItem === sourceView ? self : constraint.firstItem
            let secondItem = constraint.secondItem === sourceView ? self : constraint.secondItem
            let copiedConstraint = NSLayoutConstraint(item: firstItem!,
                                                      attribute: constraint.firstAttribute,
                                                      relatedBy: constraint.relation,
                                                      toItem: secondItem,
                                                      attribute: constraint.secondAttribute,
                                                      multiplier: constraint.multiplier,
                                                      constant: constraint.constant)
            self.addConstraint(copiedConstraint)
        }
    }
}
