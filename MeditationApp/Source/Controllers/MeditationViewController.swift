//
//  MeditationWarmupViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

enum CallStackCase {
    case appWillEnterForeground
    case appDidBecomeActive
    case appDidEnterBackground
    case appWillResignActive
}

class MeditationViewController: UIViewController {
    // Outlets
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var instructionLabel: UILabel!
    @IBOutlet weak var SkipButton: UIButton!
    @IBOutlet weak var finishButton: BorderedButton!
    
    // Meditation
    var meditation = Meditation.main
    
    // Notification Manager
    var notificationManager = NotificationManager()
    
    // Brightness
    let currentBrightness = UIScreen.main.brightness
    var lightOn: Bool = false {
        didSet {
            UIScreen.main.brightness = lightOn ? currentBrightness : 0.0
        }
    }
        
    var callStack: [CallStackCase] = []
    
    // Alert
    let disruptMeditationAlert = DisruptMeditationAlertViewController()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.navigationBar.isHidden = true
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
        
        meditation.delegate = self
        meditation.start()
        
        UIScreen.main.wantsSoftwareDimming = true
        
        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillResignActive), name: UIApplication.willResignActiveNotification, object: nil)
                
        NotificationCenter.default.addObserver(self, selector: #selector(appDidBecomeActive), name: UIApplication.didBecomeActiveNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillEnterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
    }
    
    @objc func appWillEnterForeground() {
        print(#function)
        
        callStack = []
        
        notificationManager.removePauseNotification()
    }
    
    @objc func appDidBecomeActive() {
        print(#function)
        
        callStack.append(.appDidBecomeActive)
        
        if meditation.isActive && !meditation.isInterrupted {
            meditation.resume()
        }
    }
    
    @objc func appDidEnterBackground() {
        // App entered the background, indicating that it may have been closed
        callStack.append(.appDidEnterBackground)

        if callStack.count != 4 {
            appClosed()
        }
        
        callStack = []
    }
    
    @objc func appWillResignActive() {
        print(#function)
        // App will become inactive, indicating that it may have been closed
        callStack.append(.appWillResignActive)
        
        if meditation.isActive && !meditation.isInterrupted {
            meditation.pause(forceStop: true)
        }
    }
    
    func appClosed() {
        notificationManager.showPauseNotification()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
                
        NotificationCenter.default.removeObserver(self, name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.willResignActiveNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.didBecomeActiveNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.willEnterForegroundNotification, object: nil)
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
    
    @IBAction func finishButtonPressed(_ sender: BorderedButton) {
        disruptMeditationAlert.show()
        disruptMeditationAlert.isFinishMeditation = true
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        lightOn = !lightOn
    }
}

extension MeditationViewController: MeditationDelegate {
    func meditation(_ meditation: Meditation, timeLeftInSeconds: Int) {
        if meditation.currentSection.type == .prepare {
            timerView.text = "\(timeLeftInSeconds)"
        } else {
            timerView.text = timeLeftInSeconds.asClockString()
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
