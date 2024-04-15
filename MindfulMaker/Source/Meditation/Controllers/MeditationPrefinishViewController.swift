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

    @IBOutlet weak var moodButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var moodValueLabel: UILabel!
    
    // Summary Labels
    
    @IBOutlet weak var summaryContainerView: UIView!
    @IBOutlet weak var meditationNameLabel: UILabel!
    @IBOutlet weak var numMeditatedLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var numPausedLabel: UILabel!
    @IBOutlet weak var terminatedLabel: UILabel!
    @IBOutlet weak var numNotesLabel: UILabel!
    
    var mood: Mood = .unknown {
        didSet {
            switch mood {
                case .unknown:
                    moodButton.setTitle("🙈", for: .normal)
                    moodValueLabel.text = "No".localized()
                
                case .newhappy:
                    moodButton.setTitle("😊", for: .normal)
                    moodValueLabel.text = "Happy".localized()

                case .relaxed:
                    moodButton.setTitle("😌", for: .normal)
                    moodValueLabel.text = "Relaxed".localized()

                case .calm:
                    moodButton.setTitle("🧘‍♂️", for: .normal)
                    moodValueLabel.text = "Calm".localized()

                    
                case .grateful:
                    moodButton.setTitle("🙏", for: .normal)
                    moodValueLabel.text = "Grateful".localized()

               
                case .connected:
                    moodButton.setTitle("🌐", for: .normal)
                    moodValueLabel.text = "Connected".localized()


                case .energized:
                    moodButton.setTitle("💪", for: .normal)
                    moodValueLabel.text = "Energized".localized()


                case .excited:
                    moodButton.setTitle("🎉", for: .normal)
                    moodValueLabel.text = "Excited".localized()


                case .fulfilled:
                    moodButton.setTitle("😇", for: .normal)
                    moodValueLabel.text = "Fulfilled".localized()


                case .inspired:
                    moodButton.setTitle("💡", for: .normal)
                    moodValueLabel.text = "Inspired".localized()


                case .peaceful:
                    moodButton.setTitle("☮️", for: .normal)
                    moodValueLabel.text = "Peaceful".localized()

                case .reflective:
                    moodButton.setTitle("🤔", for: .normal)
                    moodValueLabel.text = "Reflective".localized()

                case .serene:
                    moodButton.setTitle("🌿", for: .normal)
                    moodValueLabel.text = "Serene".localized()

                default:
                    break
            }
        }
    }
    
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
        
        noteService?.session = meditationService.meditationSession
        noteService?.meditation = meditationService.meditation
        
        summaryContainerView.layer.cornerRadius = 16
        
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
                
        let lastMood = UserDefaults.standard.integer(forKey: K.UserDefaults.mood)
     
        mood = Mood(rawValue: lastMood)!
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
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
    
    
    @IBAction func noteButtonTouchUpInside(_ sender: UIButton) {
        let vc = SwinjectStoryboard.defaultContainer.resolve(NoteViewController.self)!
        
        vc.showSheet(animated: true) {
            if let s = self.summaryService {
                self.numNotesLabel.text = String(s.numNotes())
            }
        }
    }
    
    private func presentMoodViewController() {
        let vc = MoodViewController()
        
        vc.changeMood = { mood in
            self.mood = mood
        }
        
        presentBottomSheet(
            viewController: vc,
            configuration: .init(
                cornerRadius: 10.0,
                pullBarConfiguration: .hidden,
                shadowConfiguration: .default
            )
        )
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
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
        
        UserDefaults.standard.set(mood.rawValue, forKey: K.UserDefaults.mood)
        
        meditationService.finish(withMood: mood)
    }
}
