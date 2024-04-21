//
//  SheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation
import UIKit

// Every BottomSheet should inherit from this class
class SheetViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = K.Colors.myWhite
        
        navigationController?.view.backgroundColor = view.backgroundColor
        navigationController?.navigationBar.backgroundColor =  view.backgroundColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]
    }
}
