//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSheetViewController: SheetViewController {
    var section: MeditationSection?
    var completion: ((_ section: MeditationSection?) -> Void)?
    var inputSection: MeditationSection?
    var sectionPosition: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 300
    }
}
