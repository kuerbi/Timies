//
//  ShareAppDialogViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.04.24.
//

import UIKit

class ShareAppDialogViewController: DialogViewController {
    var days: Int = 3
    
    
    @IBOutlet weak var shareAppButton: UIButton!
    
    @IBOutlet weak var bodyView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bodyView.layer.cornerRadius = K.cornerRadius
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
    }
        
    @IBAction func shareButtonTouchUpInside(_ sender: UIButton) {
        shareApp()
     
        UserDefaults.standard.setValue(true, forKey: K.UserDefaults.shareMeditationDialogShown)
    }
    
    @IBAction func dontShareAppButtonTouchUpInside(_ sender: UIButton) {
        dismiss(animated: true)
        UserDefaults.standard.setValue(true, forKey: K.UserDefaults.shareMeditationDialogShown)
    }
    
    private func shareApp() {
        let textToShare = String(format: "share_text_in_history_info".localized(), days, K.appID)
        let items: [Any] = [textToShare, URL(string: K.shareAppLink)!]
        
        let activityViewController = UIActivityViewController(activityItems: items, applicationActivities: nil)
        
        activityViewController.popoverPresentationController?.sourceView = shareAppButton
        activityViewController.popoverPresentationController?.sourceRect = shareAppButton.bounds
        
        present(activityViewController, animated: true)
    }
}
