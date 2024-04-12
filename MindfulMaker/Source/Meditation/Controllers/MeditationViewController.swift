//
//  MeditationWarmupViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard

final class MeditationViewController: MasterViewController {
    static let storyboardID = "MeditationView"
    
    // Outlets
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var instructionLabel: UILabel!
    @IBOutlet weak var skipButton: UIButton!
    @IBOutlet weak var finishButton: SpecialButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var sectionLabel: UILabel!
    
    // Dependencies
    var meditationService: MeditationService!
    
    // Notification Manager
    var notificationManager = NotificationManager()
    
    var disruptMeditationAlert: DisruptMeditationAlertViewController!
    
    let overlayView = UIView(frame: UIScreen.main.bounds)
    
    // Brightness
    var lastBrightness = UIScreen.main.brightness
    let lowestBrightness = 0.0
    
    var hasFinishTouchesEndedFinished = false
            
    var lightOn: Bool = true {
        didSet {
            UIScreen.main.wantsSoftwareDimming = true
            UIScreen.main.brightness = lightOn ? lastBrightness : lowestBrightness
            
            let animationDuration = 0.25

            if !lightOn {
                overlayView.backgroundColor = UIColor.black
                overlayView.alpha = 0.0
                UIScreen.main.brightness = lowestBrightness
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
        
    override func viewDidLoad() {
        super.viewDidLoad()
         
        // Setup TimerView
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
        
        // Set Labels
        titleLabel.text = meditationService.meditation.title
        subtitleLabel.text = meditationService.meditation.reason?.title
        sectionLabel.text = String(format: "section_x/x".localized(), (meditationService.currentDurationSectionNumber + 1), (meditationService.lastDurationSectionNumber() + 1))
        instructionLabel.text = meditationService.currentSection.instruction
        timerView.timeLeft = meditationService.currentSection.duration
        timerView.duration = meditationService.currentSection.duration
                
        meditationService.delegate = self
        
        // Set Labels
        finishButton.touchesEndedFinished = finishTouchesEndedFinished
        
        // Deactivate the swipe back gesture
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        
        NotificationCenter.default.addObserver(self, selector: #selector(appDidEnterBackground), name: UIApplication.didEnterBackgroundNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillResignActive), name: UIApplication.willResignActiveNotification, object: nil)
                
        NotificationCenter.default.addObserver(self, selector: #selector(appDidBecomeActive), name: UIApplication.didBecomeActiveNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(appWillEnterForeground), name: UIApplication.willEnterForegroundNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector: #selector(screenBrightnessDidChange(_:)), name: UIScreen.brightnessDidChangeNotification, object: nil)
    }
        
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        UIApplication.shared.isIdleTimerDisabled = true
        
        hasFinishTouchesEndedFinished = false
  
        skipButton.isHidden = meditationService.currentDurationSectionNumber == meditationService.lastDurationSectionNumber()
        
        // Set the value of the timer
        timerView.timeLeft = meditationService.currentTimerSection().duration
        
        navigationController?.navigationBar.isHidden = true
        navigationController?.tabBarController?.tabBar.isHidden = true
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        meditationService.start()
    }
    
    //MARK: - App States
    @objc func appWillResignActive() {
        UIScreen.main.wantsSoftwareDimming = true
        UIScreen.main.brightness = lastBrightness
        
        if meditationService.isActive && !meditationService.isInterrupted {
            meditationService.pause()
        }
    }
    
    @objc func appDidBecomeActive() {
        if meditationService.isActive && !meditationService.isInterrupted {
            meditationService.resume()
        }
    }
    
    @objc func appDidEnterBackground() {
        if meditationService.isActive && meditationService.state == .pause && !meditationService.isInterrupted {
            notificationManager.showPauseNotification()
        }
    }
    
    @objc func appWillEnterForeground() {
        if !lightOn {
            UIScreen.main.wantsSoftwareDimming = true
            UIScreen.main.brightness = lowestBrightness
        }
        
        notificationManager.removePauseNotification()
    }
        
    @objc func screenBrightnessDidChange(_ notification: Notification) {
        if let screen = notification.object as? UIScreen {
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
        
        navigationController?.navigationBar.isHidden = false
        navigationController?.tabBarController?.tabBar.isHidden = false
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        meditationService.cancel()
    }
    
    @IBAction func skipButtonPressed(_ sender: UIButton) {
        meditationService.skipSection()
    }
    
    @IBAction func finishButtonPressed(_ sender: BorderedButton) {
        if !hasFinishTouchesEndedFinished {
            disruptMeditationAlert.show()
        }
    }
    
    func finishTouchesEndedFinished() {
        hasFinishTouchesEndedFinished = true
        meditationService.prefinish()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        if (!lightOn) {
            lightOn = true
        } else {
            guard let touch = touches.first else { return }
            
            let touchPoint = touch.location(in: self.view)
            
            if timerView.frame.contains(touchPoint) {
                if (meditationService.state != .pause) {
                    meditationService.pause()
                } else {
                    meditationService.resume()
                }
            }
        }
        
        if meditationService.currentSection.command is MeditationSectionCommandTimer {
            let currentSection = meditationService.currentSection.command as! MeditationSectionCommandTimer
            
            meditationService(meditationService, timeLeftInSeconds: currentSection.timeLeftInSeconds)
        }
        
    }
    
    
    @IBAction func lightBulbPressed(_ sender: UIButton) {
        lightOn = !lightOn
    }
}

extension MeditationViewController: MeditationServiceDelegate {
    func meditationService(_ meditation: MeditationService, timeLeftInSeconds: Int) {
        if lightOn {
            timerView.timeLeft = timeLeftInSeconds
        }
    }
    
    func meditationService(_ meditation: MeditationService, sectionChanged: MeditationSection) {
        let condition = meditation.currentDurationSectionNumber == meditation.lastDurationSectionNumber()

        
        if (condition) {
            UIView.animate(withDuration: K.animationDuration, animations: {
                self.skipButton.alpha = 0.0
            }) { complete in
                if (complete) {
                    Timer.scheduledTimer(withTimeInterval: K.animationDuration, repeats: false) { Timer in
                        self.skipButton.isHidden = true
                    }
                }
            }
        }

        
        sectionLabel.text = String(format: "section_x/x".localized(), (meditation.currentDurationSectionNumber + 1), (meditation.lastDurationSectionNumber() + 1))
        
        timerView.duration = sectionChanged.duration
        
        instructionLabel.text = sectionChanged.instruction
    }
    
    func meditationService(_ meditation: MeditationService, oldState: MeditationState, newState: MeditationState) {
        if newState == .pause {
            timerView.isPaused = true
        } else
        if newState == .resume {
            instructionLabel.text = meditation.currentSection.instruction
            timerView.isPaused = false
        } else
        if newState == .prefinished {
            UIScreen.main.brightness = lastBrightness
            performSegue(withIdentifier: "GoToFinishMeditation", sender: self)
        } else if newState == .canceled {
            navigationController?.popViewController(animated: false)
        }
    }
}
