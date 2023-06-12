//
//  ViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import UIKit

class MeditationViewController: UIViewController {
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var stateLabel: UILabel!
    @IBOutlet weak var startButton: UIButton!
    
    var isMeditationRunning: Bool = false
    var meditationTimer: Timer?
    
    var meditation = Meditation.shared
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        meditation.delegate = self

        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .medium)
        timeLabel.text = Utils.secondsToClockFormat(10)
        
        stateLabel.text = ""
    }
    
    @IBAction func meditationButtonPressed(_ sender: UIButton) {
        if !meditation.runs {
            startMeditation()
            setButtonText("Pause")
        } else {
            pauseMeditation()
            setButtonText("Weiter")
        }
      
    }
    
    private func setButtonText(_ text: String) {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont(name: "System", size: 30) ?? UIFont.systemFont(ofSize: 30)
        ]
        let attributedTitle = NSAttributedString(string: text, attributes: attributes)
        
        startButton.setAttributedTitle(attributedTitle, for: .normal)
    }
    
    func startMeditation() {
        meditation.start(withSessions: [
            MeditationSession(name: "Prepare", duration: 3, soundUrl: Bundle.main.url(forResource: "prepare", withExtension: "mp3")),
            MeditationSession(name: "Meditation", duration: 10, soundUrl: Bundle.main.url(forResource: "gong", withExtension: "mp3")),
            MeditationSession(name: "", duration: 0)
        ])
    }
    
    func pauseMeditation() {
        meditation.pause()
    }
}

//MARK: - Meditation Delegate
extension MeditationViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, isStarted: Bool) {
        if isStarted {
            setButtonText("Pause")
        } else {
            setButtonText("Start")
        }
    }
    
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSession) {
        self.stateLabel.text = sessionChanged.name
    }
    
    func meditation(_ meditation: Meditation, timeString: String) {
        self.timeLabel.text = timeString
    }
    
}
