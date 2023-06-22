//
//  FinishMeditationViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class FinishMeditationViewController: UIViewController {
    let meditation = MeditationService.main
    
    @IBOutlet weak var bigMood: UIImageView!
    
    @IBOutlet weak var okayMoodButton: UIButton!
    @IBOutlet weak var goodMoodButton: UIButton!
    @IBOutlet weak var happyMoodButton: UIButton!
    @IBOutlet weak var veryHappyMoodButton: UIButton!
    @IBOutlet weak var feelLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var pointsLabel: UILabel!
    
    var mood: Moods = .unknown
    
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
        okayMoodButton.isSelected = true
        goodMoodButton.isSelected = false
        happyMoodButton.isSelected = false
        veryHappyMoodButton.isSelected = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        titleLabel.text = titleWords.randomElement()
        setPointsLabelFrom(points: meditation.totalDuration)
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
            bigMood.image = UIImage(systemName: "circle")
            feelLabel.text = "None"
            mood = .unknown
        } else {
            bigMood.image = sender.imageView?.image
        }
        
        okayMoodButton.isSelected = false
        goodMoodButton.isSelected = false
        happyMoodButton.isSelected = false
        veryHappyMoodButton.isSelected = false
        
        sender.isSelected = select
    }
        
    @IBAction func doneButtonPressed(_ sender: UIButton) {
        if let navigationController = self.navigationController {
            navigationController.popToRootViewController(animated: false)
        }
        
        meditation.finish(withMood: mood)
    }
}
