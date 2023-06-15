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
    @IBOutlet weak var startButton: CircularButton!
//    @IBOutlet weak var pauseButton: UIButton!
    @IBOutlet weak var picker: UIPickerView!
    
    var minuteLabel: UILabel = UILabel()
        
    var pickerDataMinutes = [Int]()

    var isMeditationRunning: Bool = false
    var meditationTimer: Timer?
    
    var meditation = Meditation()
    
//    func disablePauseButton() {
//        pauseButton.isEnabled = false
//        pauseButton.isHidden = true
//    }
    
//    func enablePauseButton() {
//        pauseButton.isEnabled = true
//        pauseButton.isHidden = false
//    }
//
    override func viewDidLoad() {
        super.viewDidLoad()
        
        createPickerViewData()
        
        self.picker.delegate = self
        self.picker.dataSource = self
        
        minuteLabel.text = "Minutes"
        minuteLabel.textColor = UIColor.white
  
        picker.setPickerLabels(labels: [0: minuteLabel], containedView: picker)
        picker.selectRow(15, inComponent: 0, animated: false)
        
//        timeLabel.isHidden = false
//        picker.isHidden = true

//        disablePauseButton()
        
        meditation.delegate = self
        
        meditation.mainSession = MeditationSession(name: "Meditation", duration: 60 * 60 * 1 + 10, soundUrl: Bundle.main.url(forResource: "gong", withExtension: "mp3"))

        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .thin)
        timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
        
        stateLabel.text = meditation.mainSession?.name
        
        let tapOnTimeLabel = UITapGestureRecognizer(target: self, action: #selector(MeditationViewController.timeLabelPressed))
        
        timeLabel.addGestureRecognizer(tapOnTimeLabel)
        
        
        startButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }
    
    @objc private func buttonTapped() {
         // Handle button tap event
         print("Circular button tapped!")
     }
    
    
    @objc
     func timeLabelPressed(sender:UITapGestureRecognizer) {
         print("tap working")
     }
    
    
    @IBAction func meditationButtonPressed(_ sender: UIButton) {
        print(#function)
        
//        if !meditation.runs {
//            print("Start meditationButtonPressed")
//
//            timeLabel.isHidden = false
//            picker.isHidden = true
//
//            startMeditation()
//            setButtonText("Fertig", button: sender)
////            enablePauseButton()
//            //UIScreen.main.wantsSoftwareDimming = true
//            //UIScreen.main.brightness = 0.0
//        } else {
//            print("FINISH")
//            meditation.finish()
////            disablePauseButton()
//
//            timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
//            stateLabel.text = meditation.mainSession?.name
//            setButtonText("Start", button: sender)
//        }
    }
    
    @IBAction func pauseButtonPressed(_ sender: UIButton) {
        if meditation.runs {
            meditation.pause()
        } else {
            startMeditation()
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
}

//MARK: - Meditation Delegate
extension MeditationViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, changedState: MeditationState) {
        print("State: \(changedState)")
        
//        if changedState == .runs {
//            setButtonText("Pause", button: pauseButton)
//        } else {
//            setButtonText("Weiter", button: pauseButton)
//        }
        
        if changedState == .finished {
            timeLabel.text = Utils.secondsToClockFormat(meditation.mainSession?.duration ?? 0)
//            disablePauseButton()
            timeLabel.isHidden = true
            picker.isHidden = false
            setButtonText("Start", button: startButton)
        }
    }
    
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSession) {
        self.stateLabel.text = sessionChanged.name
    }
    
    func meditation(_ meditation: Meditation, timeString: String) {
        self.timeLabel.text = timeString
    }
}

extension MeditationViewController: UIPickerViewDelegate {
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return String(format: "%2d", pickerDataMinutes[row])
    }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        var label = UILabel()
        
        if let v = view as? UILabel { label = v }
        
        label.font = UIFont.monospacedDigitSystemFont(ofSize: 44, weight: .thin)
        label.textColor = UIColor.white
        
      
        label.text = String(format: "%2d", pickerDataMinutes[row])
     
        label.textAlignment = .center
        return label
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        return 64.0
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerDataMinutes[row] == 1 {
            self.minuteLabel.text = "Minute"
        } else {
            self.minuteLabel.text = "Minutes"
        }
    }
}

extension MeditationViewController: UIPickerViewDataSource {
    func createPickerViewData() {
        for n in 1...360 {
            pickerDataMinutes.append(n)
        }
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        pickerDataMinutes.count
    }
}
