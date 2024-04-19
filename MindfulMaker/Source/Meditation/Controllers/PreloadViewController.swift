//
//  PreloadViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.04.24.
//

import UIKit

class PreloadViewController: UIViewController {
    @IBOutlet weak var lotusLabel: UILabel!
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: DialogViewController.self))
       
        self.modalPresentationStyle = .overFullScreen
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        lotusLabel.text = ["🧘","🧘🏻","🧘🏼","🧘🏽","🧘🏾","🧘🏿","🧘‍♀️","🧘🏻‍♀️","🧘🏼‍♀️","🧘🏽‍♀️","🧘🏾‍♀️","🧘🏿‍♀️"].randomElement()
    }
}
