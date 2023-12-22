//
//  FinishMeditationViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

final class MeditationPrefinishViewController: UIViewController {
    static let storyboardID = "MeditationPrefinishView"

    var meditationService: MeditationService!
    
    @IBOutlet weak var bigMood: UIImageView!
    
    @IBOutlet weak var okayMoodButton: UIButton!
    @IBOutlet weak var goodMoodButton: UIButton!
    @IBOutlet weak var happyMoodButton: UIButton!
    @IBOutlet weak var veryHappyMoodButton: UIButton!
    @IBOutlet weak var feelLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var pointsLabel: UILabel!
    @IBOutlet weak var cancelButton: SpecialButton!
    
    var mood: Mood = .unknown
    
    let titleWords = ["Wonderful".localized(),
                      "Marvelous".localized(),
                      "Fantastic".localized(),
                      "Excellent".localized(),
                      "Delightful".localized(),
                      "Splendid".localized(),
                      "Nice".localized(),
                      "Beautiful".localized()]
    
//    func setPointsLabelFrom(points: Int) {
//        if points == 1 {
//            pointsLabel.text = "one_light_point".localized()
//        } else {
//            pointsLabel.text = String(format: "more_light_points".localized(), points)
//        }
//        
//    }
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
       deselectAll()
       cancelButton.touchesEndedFinished = cancelTouchesEndedFinished
    }
    
    
    func cancelTouchesEndedFinished() {
        if let navigationController = self.navigationController {
            
            if let targetViewController = navigationController.viewControllers.dropLast(2).last {
                navigationController.popToViewController(targetViewController, animated: false)
            } else {
                navigationController.popToRootViewController(animated: false)
            }
            
        }
        
        meditationService.cancel()
    }
    
    func deselectAll() {
        okayMoodButton.isSelected = false
        goodMoodButton.isSelected = false
        happyMoodButton.isSelected = false
        veryHappyMoodButton.isSelected = false
    }
    
    func updateMood() {
        switch mood {
            case .unknown:
                feelLabel.text = "Unknown"
                bigMood.image = nil
            
            case .okay:
                feelLabel.text = "okay_mood".localized()
                bigMood.image = UIImage(named: "mood-okay")
                okayMoodButton.isSelected = true
            
            case .good:
                feelLabel.text = "Good".localized()
                bigMood.image = UIImage(named: "mood-good")
                goodMoodButton.isSelected = true

            case .happy:
                feelLabel.text = "Happy".localized()
                bigMood.image = UIImage(named: "mood-happy")
                happyMoodButton.isSelected = true

            case .veryhappy:
                feelLabel.text = "Very Happy".localized()
                bigMood.image = UIImage(named: "mood-very_happy")
                veryHappyMoodButton.isSelected = true
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = true
        navigationController?.tabBarController?.tabBar.isHidden = true
        
        // TODO: LightPoints berechnen?
        let lightPoints = meditationService.totalDuration
        
        if lightPoints > 3 {
            titleLabel.text = titleWords.randomElement()
        } else {
            titleLabel.text = "Oh".localized()
        }
        
        // setPointsLabelFrom(points: lightPoints)
        
        deselectAll()
        
        let lastMood = UserDefaults.standard.integer(forKey: K.UserDefaults.mood)
     
        mood = Mood(rawValue: lastMood)!
        updateMood()
    }
    
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        navigationController?.navigationBar.isHidden = false
        navigationController?.tabBarController?.tabBar.isHidden = false
    }
    
    
    @IBAction func moodButtonDown(_ sender: UIButton) {
        var select = true
        
        if sender == okayMoodButton {
            mood = .okay
            feelLabel.text = "okay_mood".localized()
        } else if sender == goodMoodButton {
            mood = .good
            feelLabel.text = "Good".localized()
        } else if sender == happyMoodButton {
            mood = .happy
            feelLabel.text = "Happy".localized()
        } else if sender == veryHappyMoodButton {
            mood = .veryhappy
            feelLabel.text = "Very Happy".localized()
        }
        
        if sender.isSelected {
            select = false
            bigMood.image = nil
            feelLabel.text = "Unknown".localized()
            mood = .unknown
        } else {
            bigMood.image = sender.imageView?.image
        }
        
        deselectAll()
        
        sender.isSelected = select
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
