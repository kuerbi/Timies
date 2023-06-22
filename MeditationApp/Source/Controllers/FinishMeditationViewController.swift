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
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func moodButtonPressed(_ sender: UIButton) {
        var select = true
        
        if sender.isSelected {
            select = false
            bigMood.image = UIImage(systemName: "circle")
            bigMood.image?.withTintColor(UIColor.red)
        } else {
           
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
        
        meditation.finish()
    }
}
