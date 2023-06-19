////
////  ViewController.swift
////  MeditationApp
////
////  Created by Michael Golenia on 12.06.23.
////
//
//import UIKit
//import SwiftAlertView
//
//class MeditationDepViewController: UIViewController {
//    // Outlets
//    @IBOutlet weak var stateLabel: UILabel!
//    @IBOutlet weak var durationLabel: UILabel!
//    @IBOutlet weak var primaryButton: MyButton!
//    @IBOutlet weak var finishOrSkipButton: MyButton!
//    @IBOutlet weak var picker: UIPickerView!
//    @IBOutlet weak var mainBarButtonItem: UIBarButtonItem!
//    @IBOutlet weak var timerView: TimerView!
//    
//    // UIKit Elements
//    var minuteLabel: UILabel = UILabel()
//    var mainBarButton: UIButton = UIButton()
//    
//    // Picker Data
//    var pickerDataMinutes = [Int]()
//
//    // Meditation Logic
//    var meditation = Meditation.main
//        
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        // Setup The Picker
//        setupPicker()
//        
//        // Setup the Meditation
//        setupMeditation()
//        
//        // MainBarButton
//        mainBarButton.setImage(UIImage(systemName: "line.3.horizontal"), for: .normal)
//        mainBarButton.tintColor = UIColor.white
//        
//        let tapBarButtonGesture = UITapGestureRecognizer(target: self, action: #selector(handleMainBarButtonTap(_:)))
//        mainBarButton.addGestureRecognizer(tapBarButtonGesture)
//        mainBarButtonItem.customView = mainBarButton
//        
//        // Buttons
//        primaryButton.translatesAutoresizingMaskIntoConstraints = false
//        let pBminWidthConstraint = primaryButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 128)
//        pBminWidthConstraint.isActive = true
//        
//        finishOrSkipButton.translatesAutoresizingMaskIntoConstraints = false
//        let fBminWidthConstraint = finishOrSkipButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 128)
//        fBminWidthConstraint.isActive = true
//        
//        timerView.isHidden = true
//        
//        stateLabel.text = meditation.mainSession?.name
//    }
//    
//    private func setupMeditation() {
//        meditation.delegate = self
//        
//        meditation.mainSession = MeditationSection(name: "Meditation", duration: 60, soundUrl: Bundle.main.url(forResource: "boen-900g", withExtension: "mp3", subdirectory: "Assets/Sounds"))
//        
//        meditation.setSessions([
//            MeditationSection(name: "Vorbereitung", duration: 15, soundUrl: Bundle.main.url(forResource: "boen-300g", withExtension: "mp3", subdirectory: "Assets/Sounds"), type: .prepare),
//            meditation.mainSession!,
//        ])
//    }
//    
//    @objc func handleMainBarButtonTap(_ gesture: UITapGestureRecognizer) {
//        if meditation.isActive {
//            showCancelAlert()
//        }
//    }
//    
//    func showCancelAlert() {
//        meditation.superPause()
//        
//        SwiftAlertView.show(title: "Discard Session?",
//                            message: "Do you really want to cancel this Session? That means the session will not count.",
//                            buttonTitles: "Yes", "No") { alert in
//        }.onButtonClicked { alertView, buttonIndex in
//            if buttonIndex == 0 {
//                self.meditation.cancel()
//            } else {
//                self.meditation.superResume()
//            }
//        }
//    }
//    
//    @IBAction func primaryButtonPressed(_ sender: UIButton) {
//        print(#function)
//        print(meditation.state)
//        
//        if meditation.state == .none {
//            meditation.start()
//        } else if meditation.state == .runs {
//            meditation.pause()
//        } else if meditation.state == .pause {
//            meditation.resume()
//        }
//    }
//    
//    @IBAction func finishButtonPressed(_ sender: UIButton) {
//        if meditation.currentSection.type == .prepare {
//            meditation.nextSection()
//            
//            return
//        }
//        
//        meditation.superPause()
//        
//        SwiftAlertView.show(title: "Finish Session",
//                            message: "Finish Session?",
//                            buttonTitles: "Yes", "No") { alert in
//            alert.backgroundColor = .white
//            alert.cancelButtonIndex = 1
//            alert.frame = CGRect(x: 0, y:0, width: 400, height: 400)
//        }.onButtonClicked { alertView, buttonIndex in
//            if buttonIndex == 0 {
//                self.meditation.finish()
//            } else {
//                self.meditation.superResume()
//            }
//        }
//    }
//    
//    private func setButtonText(_ text: String, button: UIButton) {
//        let attributes: [NSAttributedString.Key: Any] = [
//            .font: UIFont(name: "System", size: 24) ?? UIFont.systemFont(ofSize: 24)
//        ]
//        let attributedTitle = NSAttributedString(string: text, attributes: attributes)
//        
//        button.setAttributedTitle(attributedTitle, for: .normal)
//    }
//}
//
////MARK: - Meditation Delegate
//extension MeditationDepViewController: MeditationDelegate {    
//    // Meditation has changed it's state
//    func meditation(_ meditation: Meditation, oldState: MeditationState, newState: MeditationState) {
//        
//        if newState == .started {
//            // Timer View
//            timerView.alpha = 0.0
//            timerView.isHidden = false
//            UIView.animate(withDuration: 0.5, animations: {
//                self.timerView.alpha = 1.0
//            })
//            
//            // Picker
//            UIView.animate(withDuration: 0.5, animations: {
//                self.picker.alpha = 0.0
//            }) { _ in
//                self.picker.isHidden = true
//            }
//            
//            // Duration Label
//            UIView.animate(withDuration: 0.5, animations: {
//                self.durationLabel.alpha = 0.0
//            }) { _ in
//                self.durationLabel.isHidden = true
//            }
//
//            // Finish Button
//            if meditation.currentSection.type == .prepare {
//                setButtonText("Skip", button: finishOrSkipButton)
//            } else {
//                setButtonText("Finish", button: finishOrSkipButton)
//
//            }
//            
//            finishOrSkipButton.isHidden = false
//            finishOrSkipButton.alpha = 0.0
//            UIView.animate(withDuration: 0.5, animations: {
//                self.finishOrSkipButton.alpha = 1.0
//            })
//            
//            // Main Bar Button
//            UIView.animate(withDuration: 0.25, animations: {
//                self.mainBarButton.alpha = 0.0
//            }) { _ in
//                self.mainBarButton.setImage(UIImage(systemName: "xmark"), for: .normal)
//
//                UIView.animate(withDuration: 0.25, animations: {
//                    self.mainBarButton.alpha = 1.0
//                })
//            }
//        }
//        
//        if newState == .runs {
//            setButtonText("Pause", button: primaryButton)
//            
//            timerView.doAnimationProgress(duration: CGFloat(meditation.timeLeftInSeconds))
//        } else if newState == .pause {
//            setButtonText("Resume", button: primaryButton)
//            
//            timerView.progress = 1.0 - meditation.progress
//            timerView.pauseAnimation()
//            
//        } else if newState == .superPause {
//            timerView.progress = 1.0 - meditation.progress
//            timerView.pauseAnimation()
//            
//        } else if newState == .superResume {
//            if !meditation.paused {
//                timerView.doAnimationProgress(duration: CGFloat(meditation.timeLeftInSeconds))
//            }
//        }
//        
//        if newState == .finished || newState == .canceled {
//            timerView.isHidden = true
//            
//            // Duration Label
//            self.durationLabel.alpha = 0.0
//            self.durationLabel.isHidden = false
//            UIView.animate(withDuration: 0.5, animations: {
//                self.durationLabel.alpha = 1.0
//            })
//            
//            picker.isHidden = false
//            UIView.animate(withDuration: 0.5, animations: {
//                self.picker.alpha = 1.0
//            })
//            
//            durationLabel.isHidden = false
//            finishOrSkipButton.isHidden = true
//            
//            // Main Bar Button
//            UIView.animate(withDuration: 0.5, animations: {
//                self.mainBarButton.alpha = 0.0
//            }) { _ in
//                self.mainBarButton.setImage(UIImage(systemName: "line.3.horizontal"), for: .normal)
//                UIView.animate(withDuration: 0.5, animations: {
//                    self.mainBarButton.alpha = 1.0
//                })
//            }
//            
//            setButtonText("Meditate", button: primaryButton)
//        }
//        
//        if newState == .canceled {
//            print("What else should happen when canceled")
//        }
//    }
//    
//    // Meditation Session Changed
//    func meditation(_ meditation: Meditation, sessionChanged: MeditationSection) {
//        self.stateLabel.text = sessionChanged.name
//        
//        timerView.resetProgress()
//        
//        setButtonText(meditation.currentSection.type == .normal ? "Finish" : "Skip", button: finishOrSkipButton)
//        
//        timerView.doAnimationProgress(duration: CGFloat(meditation.timeLeftInSeconds))
//    }
//    
//    func meditation(_ meditation: Meditation, timeLeftInSeconds: Int) {
//        self.timerView.text = Utils.secondsToClockFormat(timeLeftInSeconds)
//    }
//}
//
//
//
////MARK: - PickerView
//extension MeditationDepViewController: UIPickerViewDataSource, UIPickerViewDelegate {
//    func setupPicker() {
//        self.picker.delegate = self
//        self.picker.dataSource = self
//        
//        minuteLabel.text = "Minute"
//        minuteLabel.textColor = UIColor.white
//  
//        picker.setPickerLabels(labels: [0: minuteLabel], containedView: picker)
//    
//        for n in 1...360 {
//            pickerDataMinutes.append(n)
//        }
//    }
//    
//    func numberOfComponents(in pickerView: UIPickerView) -> Int {
//        return 1
//    }
//
//    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
//        return pickerDataMinutes.count
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//        return String(format: "%2d", pickerDataMinutes[row])
//    }
//
//    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
//        var label = UILabel()
//        
//        if let v = view as? UILabel { label = v }
//        
//        label.font = UIFont.monospacedDigitSystemFont(ofSize: 44, weight: .thin)
//        label.textColor = UIColor.white
//        label.text = String(format: "%2d", pickerDataMinutes[row])
//        label.textAlignment = .center
//        
//        return label
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
//        return 64.0
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
//        self.minuteLabel.text = pickerDataMinutes[row] == 1 ? "Minute" : "Minutes"
//        
//        meditation.mainSession = MeditationSection(name: "Meditation", duration: 60 * pickerDataMinutes[row], soundUrl: Bundle.main.url(forResource: "boen-900g", withExtension: "mp3"))
//        
//        meditation.setSessions([
//            MeditationSection(name: "Vorbereitung", duration: 15, soundUrl: Bundle.main.url(forResource: "boen-300g", withExtension: "mp3"), type: .prepare),
//            meditation.mainSession!,
//        ])
//    }
//}
//
//// Change Brightness of Screen
//// UIScreen.main.wantsSoftwareDimming = true
//// UIScreen.main.brightness = 0.0
