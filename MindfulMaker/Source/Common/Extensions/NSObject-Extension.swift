//
//  NSObject-Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.12.23.
//

import Foundation

extension NSObject {
    class var identifier: String {
        return String(describing: self)
    }
}
