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
    @IBOutlet weak var pauseButton: UIButton!
    
    var isMeditationRunning: Bool = false
    var meditationTimer: Timer?
    
    var meditation = Meditation()
    
    func disablePauseButton() {
        pauseButton.isEnabled = false
        pauseButton.isHidden = true
    }
    
    func enablePauseButton() {
        pauseButton.isEnabled = true
        pauseButton.isHidden = false
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        disablePauseButton()
        
        meditation.delegate = self
        
        meditation.mainSession = MeditationSession(name: "Meditation", duration: 10, soundUrl: Bundle.main.url(forResource: "gong", withExtension: "mp3"))

        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .medium)
        timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
        
        stateLabel.text = meditation.mainSession?.name
    }
    
    @IBAction func meditationButtonPressed(_ sender: UIButton) {
        if !meditation.runs {
            startMeditation()
            setButtonText("Fertig", button: sender)
            enablePauseButton()
            //UIScreen.main.wantsSoftwareDimming = true
            //UIScreen.main.brightness = 0.0
        } else {
            meditation.finish()
            disablePauseButton()
            
            timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
            stateLabel.text = meditation.mainSession?.name
            setButtonText("Starten", button: sender)
        }
    }
    
    @IBAction func pauseButtonPressed(_ sender: UIButton) {
        if meditation.runs {
            pauseMeditation()
            setButtonText("Weiter", button: sender)
        } else {
            startMeditation()
            setButtonText("Pause", button: sender)
        }
    }
    
    
    private func setButtonText(_ text: String, button: UIButton) {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont(name: "System", size: 30) ?? UIFont.systemFont(ofSize: 30)
        ]
        let attributedTitle = NSAttributedString(string: text, attributes: attributes)
        
        button.setAttributedTitle(attributedTitle, for: .normal)
    }
    
    func startMeditation() {
        meditation.start(withSessions: [
            MeditationSession(name: "Vorbereitung", duration: 5, soundUrl: Bundle.main.url(forResource: "prepare", withExtension: "mp3")),
            meditation.mainSession!,
        ])
    }
    
    func pauseMeditation() {
        meditation.pause()
    }
}

//MARK: - Meditation Delegate
extension MeditationViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, changedState: MeditationState) {
        print("State: \(changedState)")
    }
    
    func meditation(_ meditation: Meditation, isStarted: Bool) {
        if isStarted {
            setButtonText("Pause", button: pauseButton)
        } else {
            timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
            disablePauseButton()
            setButtonText("Starten", button: startButton)
        }
    }
    
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSession) {
        self.stateLabel.text = sessionChanged.name
    }
    
    func meditation(_ meditation: Meditation, timeString: String) {
        self.timeLabel.text = timeString
    }
    
}
