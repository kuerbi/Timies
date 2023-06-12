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
    
    var isMeditationRunning: Bool = false
    var meditationTimer: Timer?
    var meditationSession = MeditationSession()
        
    override func viewDidLoad() {
        super.viewDidLoad()

        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .medium)
        timeLabel.text = Utils.secondsToClockFormat(meditationSession.duration)
    }
    
    @IBAction func startButtonPressed(_ sender: UIButton) {
        startMeditation(session: self.meditationSession)
    }
    
    func startMeditation(session: MeditationSession) {
        if meditationTimer == nil {
            var seconds = 0

            meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if seconds < session.duration {
                    self.timeLabel.text = Utils.secondsToClockFormat(session.duration - seconds)
                    seconds += 1
                } else {
                    self.timeLabel.text = Utils.secondsToClockFormat(0)
                    timer.invalidate()
                    self.meditationTimer = nil
                }
            }
        }
    }
}

