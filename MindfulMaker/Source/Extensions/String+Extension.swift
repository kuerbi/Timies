//
//  String+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import Foundation

extension String {
    func localized() -> String {
        return NSLocalizedString(
            self,
            tableName: "Localizable",
            bundle: .main,
            value: self,
            comment: self
        )
    }
}
