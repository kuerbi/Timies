//
//  MeditationWarmupViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class MeditationWarmupViewController: UIViewController {
    // Outlets
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var instructionLabel: UILabel!
    @IBOutlet weak var SkipButton: UIButton!
    
    // Meditation
    var meditation = Meditation.main
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        navigationController?.navigationBar.isHidden = true
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
        
        meditation.delegate = self
        meditation.start()
    }
    
    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "SkipSession" {
            meditation.skipSession()
        } else if segue.identifier == "CancelMeditation" {
            meditation.cancel()
        }
        
        print(segue.identifier)
    }
}

extension MeditationWarmupViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, timeLeftInSeconds: Int) {
        timerView.text = "\(timeLeftInSeconds)"
    }
    
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSection) {
        
    }
    
    func meditation(_ meditation: Meditation, oldState: MeditationState, newState: MeditationState) {
        
    }
}
