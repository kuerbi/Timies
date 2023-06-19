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
    }
    
    
    @IBAction func finishButtonPressed(_ sender: MyButton) {
        print("Pressed")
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
