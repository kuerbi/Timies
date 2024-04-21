//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSheetViewController: UIViewController {
    var section: MeditationSection?
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]
    }
}
