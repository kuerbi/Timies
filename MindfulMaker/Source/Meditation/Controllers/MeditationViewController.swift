//
//  MeditationWarmupViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard
import BottomSheet

final class MeditationViewController: MasterViewController {
    static let storyboardID = "MeditationView"
    
    // Outlets
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var skipButton: UIButton!
    @IBOutlet weak var finishButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var sectionLabel: UILabel!
    @IBOutlet weak var pauseButton: UIButton!
    
    override var prefersStatusBarHidden: Bool {
        UIApplication.shared.isStatusBarHidden = true
        return true
    }
    
    // Dependencies
    var meditationService: MeditationService!
    
    var settingsService: SettingsService = SettingsService.shared
    
    // Notification Manager
    var notificationManager = NotificationManager()
    
    var disruptMeditationAlert: YesNoDialogViewController!
    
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
    
    private var isShowNoteController = false
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        meditationService.prestart()
        
        lightOn = !settingsService.beginsDark
        
        // Finish Button
        let finishLongGesture = UILongPressGestureRecognizer(target: self, action: #selector(finishButtonLongPressed))
        finishButton.addGestureRecognizer(finishLongGesture)
        
        // Cancel Button
        let cancelLongGesture = UILongPressGestureRecognizer(target: self, action: #selector(cancelButtonLongPressed))
        cancelButton.addGestureRecognizer(cancelLongGesture)
         
        // Setup TimerView
        // Set Labels
        titleLabel.text = meditationService.meditation.title
 
        sectionLabel.text = String(format: "section_x/x".localized(), (meditationService.currentDurationSectionNumber + 1), (meditationService.lastDurationSectionNumber() + 1))
 
        meditationService.delegate = self
        
        timerView.totalDuration = meditationService.totalMeditationDuration
        timerView.sectionDuration = meditationService.currentTimerSection().duration
        
        if timerView.timerType == .total {
            timerView.seconds = meditationService.totalTimeLeft
        } else {
            timerView.seconds = meditationService.currentTimeLeft
        }
        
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
    
        // Set skip button
        if meditationService.currentDurationSectionNumber == meditationService.lastDurationSectionNumber() {
            skipButton.alpha = 0.5
            skipButton.isEnabled = false
        }
          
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
        if meditationService.isActive && !meditationService.isInterrupted && !isShowNoteController {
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
        let meditationDuration = Utils.toMinuteOrSecondsString(meditationService.meditationDuration)
        
        present(disruptMeditationAlert, animated: true)
        
        disruptMeditationAlert.configure(
            title: "meditation_cancel_title".localized(),
            body: String(format: "meditation_cancel_body_format".localized(), meditationDuration),
            tipp: "cancel_tipp".localized()
        )
        
        meditationService.interrupted()
        
        disruptMeditationAlert.actionPressed = { action in
            switch action {
                case .yes:
                    self.meditationService.cancel()
                    self.meditationService.isInterrupted = false
                
                case .no:
                    self.meditationService.resume()
                    self.meditationService.isInterrupted = false
            }
        }
    }
    
    @objc func cancelButtonLongPressed() {
        meditationService.cancel()
    }
    
    @IBAction func skipButtonPressed(_ sender: UIButton) {
        meditationService.skipSection()
    }
    
    @IBAction func finishButtonPressed(_ sender: BorderedButton) {
        let meditationDuration = Utils.toMinuteOrSecondsString(meditationService.meditationDuration)
        disruptMeditationAlert.show()
        disruptMeditationAlert.configure(
            title: "meditation_finish_title".localized(),
            body: String(format: "meditation_finish_body_format".localized(), meditationDuration),
            tipp: "finish_tipp".localized()
        )
        meditationService.interrupted()
        
        disruptMeditationAlert.actionPressed = { action in
            switch action {
                case .yes:
                    self.meditationService.prefinish(endedEarly: true)
                    self.meditationService.isInterrupted = false
                
                case .no:
                    self.meditationService.resume()
                    self.meditationService.isInterrupted = false
            }
        }
    }
    
    @objc func finishButtonLongPressed() {
        meditationService.prefinish(endedEarly: true)
    }
    
    
    @IBAction func pauseButtonPressed(_ sender: UIButton) {
        if (meditationService.state != .pause) {
            meditationService.pause()
        } else {
            meditationService.resume()
        }
    }
    
    func finishTouchesEndedFinished() {
        hasFinishTouchesEndedFinished = true
        meditationService.prefinish(endedEarly: true)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        if (!lightOn) {
            lightOn = true
        } else {
            guard let touch = touches.first else { return }
            
            let touchPoint = touch.location(in: self.view)
            
            if timerView.frame.contains(touchPoint) {
                timerView.toggleTimerType()
                if timerView.timerType == .total {
                    timerView.seconds = meditationService.totalTimeLeft
                } else {
                    timerView.seconds = meditationService.currentTimeLeft
                }
            }
        }
        
//        if meditationService.currentSection?.command is MeditationSectionCommandTimer {
//            let currentSection = meditationService.currentSection?.command as! MeditationSectionCommandTimer
//            
//            meditationService(meditationService, currentTimeLeft: currentSection.currentTime, totalTimeLeft: meditationService.totalMeditationDuration)
//        }
        
    }
    
    
    @IBAction func lightBulbPressed(_ sender: UIButton) {
        lightOn = !lightOn
    }
    
    
    @IBAction func notesButtonPressed(_ sender: UIButton) {
        let vc = SwinjectStoryboard.defaultContainer.resolve(NoteViewController.self)!
        
        vc.meditationService = meditationService
        vc.modalPresentationStyle = .formSheet
        
        meditationService.pause()
        
        vc.showSheet(animated: true) {
            self.meditationService.resume()
            self.isShowNoteController = false
        }
        
        isShowNoteController = true
    }
    
}

extension MeditationViewController: MeditationServiceDelegate {
    func meditationService(_ meditationService: any MeditationService, currentTimeLeft: Int, totalTimeLeft: Int) {
        if lightOn {
            if timerView.timerType == .total {
                timerView.seconds = totalTimeLeft
            } else {
                timerView.seconds = currentTimeLeft
            }
        }
    }
    
    func meditationService(_ meditation: MeditationService, sectionChanged: MeditationSection) {
        print(#function)
        if meditation.currentDurationSectionNumber == meditation.lastDurationSectionNumber() {
            skipButton.alpha = 0.5
            skipButton.isEnabled = false
        }

        sectionLabel.text = String(format: "section_x/x".localized(), (meditation.currentDurationSectionNumber + 1), (meditation.lastDurationSectionNumber() + 1))
        
        if sectionChanged.type == .timer || sectionChanged.type == .pause {
            timerView.sectionDuration = sectionChanged.duration
        }
    }
    
    func meditationService(_ meditation: MeditationService, oldState: MeditationState, newState: MeditationState) {
        if newState == .pause {
            timerView.isPaused = true
            pauseButton.setImage(UIImage(systemName: "play.circle"), for: .normal)
        } else
        if newState == .resume {
            timerView.isPaused = false
            pauseButton.setImage(UIImage(systemName: "pause.circle"), for: .normal)
        } else
        if newState == .prefinished {
            UIScreen.main.brightness = lastBrightness
            performSegue(withIdentifier: "GoToFinishMeditation", sender: self)
        } else if newState == .canceled {
            if let viewControllers = navigationController?.viewControllers {
                if viewControllers.count >= 3 {
                    let viewControllerToPopTo = viewControllers[viewControllers.count - 3]
                    navigationController?.popToViewController(viewControllerToPopTo, animated: true)
                } else {
                    navigationController?.popViewController(animated: true)
                }
            }
        }
    }
}
