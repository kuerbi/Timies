//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSheetViewController: SheetViewController {
    var section: MeditationSection?
    var completion: ((_ section: MeditationSection?, _ position: Int) -> Void)?
    var onDismiss: (() -> Void)?

    var inputSection: MeditationSection?
    var sectionPosition: Int = 0
    
    init() {
        super.init(nibName: nil, bundle: nil)
        
        modalPresentationStyle = .overCurrentContext
        modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 320
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        onDismiss?()
    }
    
    func setupNavigation() {
        navigationItem.leftBarButtonItem = nil
        navigationItem.backBarButtonItem = nil
        
        navigationController?.navigationItem.leftBarButtonItem = nil
        navigationController?.navigationItem.backBarButtonItem = nil
        navigationController?.navigationItem.backButtonTitle = "j"
    }
}
