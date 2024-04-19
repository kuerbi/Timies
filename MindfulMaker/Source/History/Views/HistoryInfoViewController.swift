//
//  HistoryInfoViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.04.24.
//

import UIKit

class HistoryInfoViewController: DialogViewController {
    var days: Int = 3
    
    @IBOutlet weak var bodyView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bodyView.layer.cornerRadius = K.cornerRadius
    }
        
    @IBAction func shareButtonTouchUpInside(_ sender: UIButton) {
        let textToShare = String(format: "share_text_in_history_info".localized(), days, K.appID)
        let activityViewController = UIActivityViewController(activityItems: [textToShare], applicationActivities: nil)
                
        self.present(activityViewController, animated: true) {
            self.dismiss(animated: true)
        }
        
        UserDefaults.standard.setValue(true, forKey: K.UserDefaults.shareMeditationDialogShown)
    }
    
    @IBAction func dontShareAppButtonTouchUpInside(_ sender: UIButton) {
        dismiss(animated: true)
        UserDefaults.standard.setValue(true, forKey: K.UserDefaults.shareMeditationDialogShown)
    }
}
