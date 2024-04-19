//
//  FinishMeditationViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard
import BottomSheet

final class MeditationPrefinishViewController: MasterViewController {
    static let storyboardID = "MeditationPrefinishView"

    var meditationService: MeditationService!
    var summaryService: SummaryService?
    var noteService: NoteService?
    var moodService: MoodService?
    
    var hasPremium: Bool = false

    @IBOutlet weak var moodButton: UIButton!
    
    @IBOutlet weak var moodBottomButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var moodValueLabel: UILabel!
    
    @IBOutlet weak var cancelButton: UIButton!
    
    // Summary Labels
    
    @IBOutlet weak var summaryContainerView: UIView!
    @IBOutlet weak var meditationNameLabel: UILabel!
    @IBOutlet weak var numMeditatedLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var numPausedLabel: UILabel!
    @IBOutlet weak var terminatedLabel: UILabel!
    @IBOutlet weak var numNotesLabel: UILabel!
        
    let titleWords = ["Wonderful".localized(),
                      "Marvelous".localized(),
                      "Fantastic".localized(),
                      "Excellent".localized(),
                      "Delightful".localized(),
                      "Splendid".localized(),
                      "Nice".localized(),
                      "Beautiful".localized()]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        presentMoodViewController()
        
        hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
        
        noteService?.session = meditationService.meditationSession
        noteService?.meditation = meditationService.meditation
        
        summaryContainerView.layer.cornerRadius = 16
        
        let cancelLongGesture = UILongPressGestureRecognizer(target: self, action: #selector(cancelButtonLongPressed))
        cancelButton.addGestureRecognizer(cancelLongGesture)
        
        if let s = summaryService {
            meditationNameLabel.text = s.meditationName()
            numMeditatedLabel.text = String(format: "x_times".localized(), s.numMeditated())
            durationLabel.text = Utils.toMinuteOrSecondsString(s.duration())
            numPausedLabel.text = String(format: "x_times".localized(), s.numPaused())
            terminatedLabel.text = (s.prematureTerminated() ? "Yes" : "No").localized()
            numNotesLabel.text = String(s.numNotes())
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = true
        navigationController?.tabBarController?.tabBar.isHidden = true
                
//        let lastMood = UserDefaults.standard.integer(forKey: K.UserDefaults.mood)
//        
//        changeMood(mood: moodService?.getMoodById(id: lastMood))
        
        _ = moodService?.getMoodById(id: 0)
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // Stop Audio
        meditationService.audioService.stopAll()
        meditationService.audioService.deleteAll()
                  
        navigationController?.navigationBar.isHidden = false
        navigationController?.tabBarController?.tabBar.isHidden = false
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == K.Segues.embedNote {
            if let vc = segue.destination as? NoteViewController {
                vc.segueIdentifier = segue.identifier
                
                vc.noteService = noteService
                vc.meditationService = meditationService
            }
        }
    }
    
    
    @IBAction func moodButtonDown(_ sender: UIButton) {
        presentMoodViewController()
    }
    
    
    @IBAction func shareMeditationTouchUpInside(_ sender: UIButton) {
        if let mood = moodService?.currentMood {
            let clock = meditationService.startDate!.asTimeString
            let durationText = Utils.toMinuteOrSecondsString(meditationService.meditationDuration)
            let feelingText = mood.name.localized().lowercased()
            let feelingEmoticon = mood.emoticon
            
            var textToShare: String = ""
            
            if mood.id == 0 {
                textToShare = String(format: "share_meditation_session_no_answer".localized(), clock, durationText, feelingText, feelingEmoticon)
            } else {
                textToShare = String(format: "share_meditation_session".localized(), clock, durationText, feelingText, feelingEmoticon)
            }
            
            let items: [Any] = [textToShare, URL(string: K.shareAppLink)!]
            
            let activityViewController = UIActivityViewController(activityItems: items, applicationActivities: nil)
            
            activityViewController.popoverPresentationController?.sourceView = sender
            activityViewController.popoverPresentationController?.sourceRect = sender.bounds
            
            present(activityViewController, animated: true)
        }
    
    }
    
    @IBAction func noteButtonTouchUpInside(_ sender: UIButton) {
        let vc = SwinjectStoryboard.defaultContainer.resolve(NoteViewController.self)!
        
        vc.showSheet(animated: true) {
            if let s = self.summaryService {
                self.numNotesLabel.text = String(s.numNotes())
            }
        }
    }
    
    private func changeMood(mood: Mood2?) {
        guard let mood = mood else { return }
        
        moodButton.setText(mood.emoticon)
        moodBottomButton.setText(mood.emoticon)
        moodValueLabel.text = mood.name.localized()
    }
    
    private func presentMoodViewController() {
        guard let vc = MoodViewController.instance() else { return }
        
        vc.changeMood = { moodId in
            self.changeMood(mood: self.moodService?.getMoodById(id: moodId))
        }
        
        presentBottomSheet(
            viewController: vc,
            configuration: .init(
                cornerRadius: K.cornerRadius,
                pullBarConfiguration: .hidden,
                shadowConfiguration: .default
            ), dismissCompletion: {
                self.changeMood(mood: self.moodService!.currentMood)
            })
    }
    
    @objc func cancelButtonLongPressed() {
       cancelMeditation()
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        let vc = YesNoDialogViewController()
                
        vc.show()
        
        vc.configure(title: "prefinish_cancel_title".localized(), body: "prefinish_cancel_body".localized(), tipp: "prefinish_cancel_tipp".localized())

        vc.actionPressed = { action in
            if action == .yes {
                self.cancelMeditation()
            }
        }
    }
    
    private func cancelMeditation() {
        if let navigationController = self.navigationController {
            
            if let targetViewController = navigationController.viewControllers.dropLast(2).last {
                navigationController.popToViewController(targetViewController, animated: false)
            } else {
                navigationController.popToRootViewController(animated: false)
            }
            
        }
        
        meditationService.cancel()
    }
    
    @IBAction func finishButtonPressed(_ sender: UIButton) {
        // Navigate to Stats/History
        if let navigationController = navigationController {
            _ = navigationController.popToRootViewController(animated: false)?.last
            navigationController.tabBarController?.selectedIndex = 1
        }
        
        if let currentMood = moodService?.currentMood {
            UserDefaults.standard.set(currentMood.id, forKey: K.UserDefaults.mood)
            
            meditationService.finish(withMood: currentMood)
        }
        

    }
}
