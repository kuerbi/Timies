//
//  CreateOrEditMeditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import UIKit

class MeditationEditViewController: UIViewController {
    @IBOutlet weak var titleLabel: UILabel!
    
    let reasonsBoxViewController = ReasonsBoxViewController()
    
    let meditationCreator = MeditationCreatorService.main

    override func viewDidLoad() {
        super.viewDidLoad()

        reasonsBoxViewController.show(createOrEditMeditation: self, animated: false)
    }
    
    func updateValues(meditationReason: MeditationReason?) {
        titleLabel.text = meditationReason?.title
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
