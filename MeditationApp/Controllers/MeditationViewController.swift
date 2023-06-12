//
//  ViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import UIKit

class MeditationViewController: UIViewController {
    @IBOutlet weak var timeLabel: UILabel!
    
    @IBOutlet weak var startButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
   
    }
    
    @IBAction func startButtonPressed(_ sender: UIButton) {
        print("Start Meditation")
    }
    

}

