//
//  MoodViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 14.04.24.
//

import UIKit

class MoodViewController: UIViewController {
    var changeMood: ((_: Mood) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()

        preferredContentSize.height = 365
    }
    
    init() {
        super.init(nibName: MoodViewController.identifier, bundle: Bundle(for: MoodViewController.self))
    }

    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
    
    
    @IBAction func moodButtonTouchUpInside(_ sender: UIButton) {
        if let mood = Mood(rawValue: sender.tag) {
            changeMood?(mood)
        }
        
        dismiss(animated: true)
    }
    
    
}
