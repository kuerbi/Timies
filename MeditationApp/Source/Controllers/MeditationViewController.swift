//
//  MeditationWarmupViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class MeditationViewController: UIViewController {
    // Outlets
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var instructionLabel: UILabel!
    @IBOutlet weak var SkipButton: UIButton!
    @IBOutlet weak var finishButton: MyButton!
    
    // Meditation
    var meditation = Meditation.main
    
    // Alert
    let disruptMeditationAlert = DisruptMeditationAlertViewController()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.navigationBar.isHidden = true
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
        
        meditation.delegate = self
        meditation.start()
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        if meditation.currentSectionNumber == 0 && meditation.currentSection.type == .prepare {
            meditation.cancel()
        } else {
            disruptMeditationAlert.show()
            disruptMeditationAlert.isFinishMeditation = false
        }
    }
    
    @IBAction func skipButtonPressed(_ sender: UIButton) {
        _ = meditation.nextSection(playSound: true)
    }
    
    
    @IBAction func finishButtonPressed(_ sender: MyButton) {
        disruptMeditationAlert.show()
        disruptMeditationAlert.isFinishMeditation = true
    }
    
}

extension MeditationViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, timeLeftInSeconds: Int) {
        if meditation.currentSection.type == .prepare {
            timerView.text = "\(timeLeftInSeconds)"
        } else {
            timerView.text = Utils.secondsToClockFormat(timeLeftInSeconds)
        }
       
    }
    
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSection) {
        if sessionChanged.type == .prepare {
            finishButton.isHidden = true
        } else {
            SkipButton.isHidden = true
            finishButton.isHidden = false
        }
    }
    
    func meditation(_ meditation: Meditation, oldState: MeditationState, newState: MeditationState) {
        if newState == .finished {
            performSegue(withIdentifier: "GoToFinishMeditation", sender: self)
        } else if newState == .canceled {
            performSegue(withIdentifier: "CancelMeditation", sender: self)
        }
    }
}
