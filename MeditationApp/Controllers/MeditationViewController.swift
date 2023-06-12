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
    var meditationSession = MeditationSession()
    
    var meditation = Meditation()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        meditation.delegate = self

        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .medium)
        timeLabel.text = Utils.secondsToClockFormat(meditationSession.duration)
        
        stateLabel.text = ""
    }
    
    @IBAction func meditationButtonPressed(_ sender: UIButton) {
        startMeditation(session: self.meditationSession)
    }
    
    private func changeButtonText(text: String) {
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont(name: "System", size: 30) ?? UIFont.systemFont(ofSize: 30)
        ]
        let attributedTitle = NSAttributedString(string: text, attributes: attributes)
        
        startButton.setAttributedTitle(attributedTitle, for: .normal)
    }
    
    func startMeditation(session: MeditationSession) {
        meditation.start(withSession: session)
    }
}

//MARK: - Meditation Delegate
extension MeditationViewController: MeditationDelegate {
    func meditation(timeString: String) {
        self.timeLabel.text = timeString
    }
}
