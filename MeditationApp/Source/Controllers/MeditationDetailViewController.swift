//
//  MeditationDetailViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class MeditationDetailViewController: UIViewController {
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    
    var meditationObject: MeditationObject?
    
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()

        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        titleLabel.text = meditationObject!.title
        subtitleLabel.text = meditationObject!.subtitle
    }
    
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {
        meditation.initWithDataFromRealm(meditationObject!)
    
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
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
