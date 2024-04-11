//
//  DisruptMeditationAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard

final class DisruptMeditationAlertViewController: MasterViewController {
    static let nibName = "DisruptMeditationAlertViewController"
    
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    @IBOutlet weak var yesButton: UIButton!
    
    var meditationService: MeditationService!
    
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
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setTexts()
    }
    
 
    func show() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
            view.alpha = 0.5
        }
        
        meditationService.interrupted()
    }
    
        
    @IBAction func yesButtonPressed(_ sender: UIButton) {
        meditationService.prefinish()
   
        self.dismiss(animated: true, completion: nil)
        meditationService.isInterrupted = false
    }
    
    @IBAction func noButtonPressed(_ sender: UIButton) {
        meditationService.resume()
        self.dismiss(animated: true, completion: nil)
        meditationService.isInterrupted = false
    }
    
    private func setTexts() {
        let meditationDuration = Utils.toMinuteOrSecondsString(meditationService.totalDuration)
                
        titleText = "meditation_finish_title".localized()
        bodyText = String(format: "meditation_finish_body_format".localized(), meditationDuration)
    }
}
