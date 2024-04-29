//
//  PrepareMeditationViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.04.24.
//

import UIKit

class PrepareMeditationViewController: UIViewController {
    @IBOutlet weak var durationLabel: UILabel!
    
    //MARK: - Dependencies
    var prepareMeditationService: PrepareMeditationService = PrepareMeditationService()
    
    var meditation: Meditation?
    var timer: Timer?
    var currentSecond: Seconds = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        currentSecond = prepareMeditationService.duration
        
        self.durationLabel.text = String(currentSecond)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // start timer
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            self.currentSecond -= 1
            
            self.durationLabel.text = String(self.currentSecond)
            
            if (self.currentSecond <= 0) {
                timer.invalidate()
                self.performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        navigationController?.navigationBar.isHidden = true
        navigationController?.tabBarController?.tabBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        navigationController?.navigationBar.isHidden = false
        navigationController?.tabBarController?.tabBar.isHidden = false
    }
    
    //MARK: - Actions
    
    @IBAction func cancelButtonTapped(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func startNowButtonTapped(_ sender: UIButton) {
        timer?.invalidate()
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
}
