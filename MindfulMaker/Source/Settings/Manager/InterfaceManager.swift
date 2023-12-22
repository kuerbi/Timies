//
//  InterfaceManager.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 22.12.23.
//

import Foundation
import UIKit

class InterfaceManager {
    static let shared = InterfaceManager()
    
    var interface: UIUserInterfaceStyle {
        didSet {
//            UserDefaults.standard.set(interface.rawValue, forKey: MyDefaults.interface)
//            MyNotificationCenter.shared.postChangeInterfaceNotification(interfaceStyle: interface)
        }
    }

    init() {
        interface = .dark
//        interface = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: MyDefaults.interface))
    }
}
