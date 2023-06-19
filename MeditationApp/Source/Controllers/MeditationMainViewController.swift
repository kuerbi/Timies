//
//  MeditationMainViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class MeditationMainViewController: UIViewController {
    @IBOutlet weak var timerView: TimerView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        timerView.backgroundColor = UIColor.clear
        timerView.color = UIColor(named: "MyBlack")!
    }
    
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        let disruptMeditationAlert = DisruptMeditationAlertViewController()
        disruptMeditationAlert.show()
        disruptMeditationAlert.isFinishMeditation = false
        
//        disruptMeditationAlert.titleText = "Cancel Session"
//        disruptMeditationAlert.bodyText = "Your mediation was paused. You meditated for 15 minutes. Do you want to cancel the meditation now?"
    }
    
    
    @IBAction func finishButtonPressed(_ sender: MyButton) {
        let disruptMeditationAlert = DisruptMeditationAlertViewController()
        disruptMeditationAlert.show()
        disruptMeditationAlert.isFinishMeditation = true
    }
        
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
