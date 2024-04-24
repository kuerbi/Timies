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
        
        preferredContentSize.height = 300
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        print("??? \(section?.path)")

        completion?(section)
    }
    
    func setupNavigation() {
        let backItem = UIBarButtonItem()
        backItem.title = ""
        
        let doneItem = UIBarButtonItem(title: "Done".localized(), style: .plain, target: self, action: #selector(doneItemTapped))
        
        navigationItem.backBarButtonItem = backItem
        navigationItem.rightBarButtonItem = doneItem
    }
    
    @objc func doneItemTapped() {
        print("UIBarButtonItem wurde gedrückt!")
        // Hier kannst du den Code platzieren, der ausgeführt werden soll, wenn das UIBarButtonItem gedrückt wird
    }
}
