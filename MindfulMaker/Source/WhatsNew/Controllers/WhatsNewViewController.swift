//
//  HelloChangesViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import UIKit

class WhatsNewViewController: UIViewController {
    @IBOutlet weak var bodyView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        bodyView.layer.cornerRadius = 16.0
    }

    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: WhatsNewViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func show() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
            view.alpha = 0.5
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        UserDefaults.standard.setValue(K.releaseNumber, forKey: K.UserDefaults.releaseNumber)
    }
    
    
    @IBAction func okayTouchUpInside(_ sender: Any) {
        dismiss(animated: true)
    }
}
