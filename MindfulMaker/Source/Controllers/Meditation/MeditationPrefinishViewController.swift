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
    
    let titleWords = ["Wonderful",
                      "Marvelous",
                      "Fantastic",
                      "Excellent",
                      "Delightful",
                      "Splendid",
                      "Nice",
                      "Beautiful"]
    
    func setPointsLabelFrom(points: Int) {
        if points == 1 {
            pointsLabel.text = String(format: "You got 1 light point", points)
        } else {
            pointsLabel.text = String(format: "You got %2d light points", points)
        }
        
    }
        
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
                feelLabel.text = "Okay"
                bigMood.image = UIImage(named: "mood-okay")
                okayMoodButton.isSelected = true
            
            case .good:
                feelLabel.text = "Good"
                bigMood.image = UIImage(named: "mood-good")
                goodMoodButton.isSelected = true

            case .happy:
                feelLabel.text = "Happy"
                bigMood.image = UIImage(named: "mood-happy")
                happyMoodButton.isSelected = true

            case .veryhappy:
                feelLabel.text = "Very Happy"
                bigMood.image = UIImage(named: "mood-very_happy")
                veryHappyMoodButton.isSelected = true
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        titleLabel.text = titleWords.randomElement()
        setPointsLabelFrom(points: meditationService.totalDuration)
        
        deselectAll()
        
        let lastMood = UserDefaults.standard.integer(forKey: K.UserDefaults.mood)
     
        mood = Mood(rawValue: lastMood)!
        updateMood()
    }
    
    
    @IBAction func moodButtonDown(_ sender: UIButton) {
        var select = true
        
        if sender == okayMoodButton {
            mood = .okay
            feelLabel.text = "Okay"
        } else if sender == goodMoodButton {
            mood = .good
            feelLabel.text = "Good"
        } else if sender == happyMoodButton {
            mood = .happy
            feelLabel.text = "Happy"
        } else if sender == veryHappyMoodButton {
            mood = .veryhappy
            feelLabel.text = "Very Happy"
        }
        
        if sender.isSelected {
            select = false
            bigMood.image = nil
            feelLabel.text = "Unknown"
            mood = .unknown
        } else {
            bigMood.image = sender.imageView?.image
        }
        
        deselectAll()
        
        sender.isSelected = select
    }
        
    @IBAction func finishButtonPressed(_ sender: UIButton) {
        if let navigationController = self.navigationController {
            navigationController.popToRootViewController(animated: false)
        }
        
        UserDefaults.standard.set(mood.rawValue, forKey: K.UserDefaults.mood)
        
        meditationService.finish(withMood: mood)
    }
}
