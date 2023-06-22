//
//  FinishMeditationViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class FinishMeditationViewController: UIViewController {
    let meditation = MeditationService.main

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        
        if let navigationController = self.navigationController {
            navigationController.popToRootViewController(animated: false)
            meditation.finish()
        }
    }
}
