//
//  MasterViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 10.04.24.
//

import UIKit

class MasterViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
    }
}
