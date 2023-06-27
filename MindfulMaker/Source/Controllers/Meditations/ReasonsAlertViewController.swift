//
//  ReasonsAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import UIKit

class ReasonsAlertViewController: UIViewController {
    
    
    init() {
        super.init(nibName: "ReasonsAlertViewController", bundle: Bundle(for: ReasonsAlertViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }


    func show() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
            view.alpha = 0.5
        }
    }
    
    
    @IBAction func okayButtonPressed(_ sender: UIButton) {
        
    }
}
