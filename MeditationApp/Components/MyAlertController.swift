//
//  MyAlertController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit

class MyAlertController: UIAlertController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Customize the appearance of the alert controller
        // For example, change the background color
        view.backgroundColor = .lightGray
        
        // Modify the appearance of buttons
//        let actionColor = UIColor.blue
//        let actionFont = UIFont.boldSystemFont(ofSize: 16)
//        
//        for action in actions {
//            action.setValue(actionColor, forKey: "titleTextColor")
//            action.setValue(actionFont, forKey: "titleTextFont")
//        }
    }
    
    // Override the presentation style to suit your needs
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // Customize the presentation style
        modalPresentationStyle = .overFullScreen
        // Set any other properties as needed
    }
    
    // Override any other methods as required for your custom behavior
    // For example, you can override the button tap handler methods
}
