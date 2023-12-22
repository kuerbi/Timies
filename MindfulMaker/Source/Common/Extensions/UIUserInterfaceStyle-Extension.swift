//
//  UIUserInterfaceStyle-Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 22.12.23.
//

import UIKit

extension UIUserInterfaceStyle {
    func stringValue() -> String {
        switch self {
            case .unspecified:
                return "System"
            case .dark:
                return "Dark"
            case .light:
                return "Light"
            default:
                return "System"
        }
    }
    
    public init(safeRawValue: Int) {
        if let v = UIUserInterfaceStyle(rawValue: safeRawValue) {
            self = v
        } else {
            self = .unspecified
        }
    }
}
