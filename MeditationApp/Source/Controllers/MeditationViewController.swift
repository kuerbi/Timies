//
//  MeditationWarmupViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

enum AppStates {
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
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    
    // Meditation
    var meditation = Meditation.main
    
    // Notification Manager
    var notificationManager = NotificationManager()
    
    // Brightness
    var lastBrightness = UIScreen.main.brightness
    
    // App States
    private var didBecomeActive = false
    private var maybeSideButtonPressed = false
    private var willResignActive = false
    private var lastAppState: AppStates = .appWillEnterForeground
    
    var lightOn: Bool = true {
        didSet {
            UIScreen.main.wantsSoftwareDimming = true
            UIScreen.main.brightness = lightOn ? lastBrightness : 0.0
            
            let animationDuration = 0.25

            if !lightOn {
                overlayView.backgroundColor = UIColor.black
                overlayView.alpha = 0.0
                UIScreen.main.brightness = 0.0
                view.addSubview(overlayView)

                UIView.animate(withDuration: animationDuration, animations: {
                    self.overlayView.alpha = 1.0
                })
            } else {
                UIScreen.main.brightness = lastBrightness
                UIView.animate(withDuration: animationDuration, animations: {
                    self.overlayView.alpha = 0.0
                }) { _ in
                    self.overlayView.removeFromSuperview()
                }

            }
        }
    }
        

    
    // Alert
    let disruptMeditationAlert = DisruptMeditationAlertViewController()
    
    let overlayView = UIView(frame: UIScreen.main.bounds)

    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Setup NavigationBar
        navigationController?.navigationBar.isHidden = true
        
        // Setup TimerView
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
        
        // Set Labels
        titleLabel.text = meditation.title
        subtitleLabel.text = meditation.subtitle
        
        meditation.delegate = self
        meditation.start()
                
        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillResignActive), name: UIApplication.willResignActiveNotification, object: nil)
                
        NotificationCenter.default.addObserver(self, selector: #selector(appDidBecomeActive), name: UIApplication.didBecomeActiveNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillEnterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(screenBrightnessDidChange(_:)), name: UIScreen.brightnessDidChangeNotification, object: nil)

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        UIApplication.shared.isIdleTimerDisabled = true
    }
    
    
    //MARK: - App States
    @objc func appWillResignActive() {
        print(#function)
        
        lastAppState = .appWillResignActive

        willResignActive = true
        maybeSideButtonPressed = didBecomeActive
      
        didBecomeActive = false
        
        UIScreen.main.wantsSoftwareDimming = true
        UIScreen.main.brightness = lastBrightness
        
        if meditation.isActive && !meditation.isInterrupted {
            meditation.pause(forceStop: true)
        }
    }
    
    @objc func appDidBecomeActive() {
        print(#function)
        
        lastAppState = .appDidBecomeActive

        didBecomeActive = true
        
        if meditation.isActive && !meditation.isInterrupted {
            meditation.resume()
        }
    }
    
    @objc func appDidEnterBackground() {
        print(#function)
        
        notificationManager.showPauseNotification()
        
        lastAppState = .appDidEnterBackground
    }
    
    @objc func appWillEnterForeground() {
        print(#function)
        
        lastAppState = .appWillEnterForeground
        
        didBecomeActive = false
        maybeSideButtonPressed = false
        willResignActive = false
        
        if !lightOn {
            UIScreen.main.wantsSoftwareDimming = true
            UIScreen.main.brightness = 0.0
        }

        
        notificationManager.removePauseNotification()
    }
        
    @objc func screenBrightnessDidChange(_ notification: Notification) {
        if let screen = notification.object as? UIScreen {
            
            print("Change brightness?: \(lightOn)")
            
            if lightOn {
                lastBrightness = screen.brightness
            }
        }
    }
 
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        UIApplication.shared.isIdleTimerDisabled = false
        
        NotificationCenter.default.removeObserver(self, name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.willResignActiveNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.didBecomeActiveNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIApplication.willEnterForegroundNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIScreen.brightnessDidChangeNotification, object: nil)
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
 
        print("light: \(lightOn)")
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
            UIScreen.main.brightness = lastBrightness
            performSegue(withIdentifier: "GoToFinishMeditation", sender: self)
        } else if newState == .canceled {
            performSegue(withIdentifier: "CancelMeditation", sender: self)
        }
    }
}
