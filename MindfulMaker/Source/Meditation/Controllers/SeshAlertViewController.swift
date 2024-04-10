//
//  DisruptMeditationAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

final class SeshAlertViewController: UIViewController {
    static let nibName = "SeshAlertViewController"
    
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    
    var yesPressed: () -> Void = {}
    
    var titleText: String = "" {
        didSet {
            titleLabel.text = titleText
        }
    }
    
    var bodyText: String = "" {
        didSet {
            bodyLabel.text = bodyText
        }
    }
        
    init() {
        super.init(nibName: Self.nibName, bundle: Bundle(for: DisruptMeditationAlertViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        bodyView.layer.cornerRadius = 16.0
        
        // Set Interface Style
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
    }
        
    func show() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
            view.alpha = 0.5
        }
    }
    
        
    @IBAction func yesButtonPressed(_ sender: UIButton) {
        yesPressed()
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func noButtonPressed(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}
