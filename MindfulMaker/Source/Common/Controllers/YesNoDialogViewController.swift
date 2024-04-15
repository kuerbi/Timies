//
//  DisruptMeditationAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard

enum YesNoAction {
    case yes
    case no
}

final class YesNoDialogViewController: MasterViewController {
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var tippLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    @IBOutlet weak var yesButton: UIButton!
        
    var actionPressed: ((_ action: YesNoAction) -> Void)?
    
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
    
    var tippText: String = "" {
        didSet {
            tippLabel.text = tippText
        }
    }
        
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: YesNoDialogViewController.self))
       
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
    }
    
    func configure(title: String, body: String, tipp: String) {
        titleText = title
        bodyText = body
        tippText = tipp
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
        self.dismiss(animated: true, completion: nil)
        actionPressed?(.yes)
    }
    
    @IBAction func noButtonPressed(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
        actionPressed?(.no)
    }
}
