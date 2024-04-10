//
//  DisruptMeditationAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit
import SwinjectStoryboard

final class DisruptMeditationAlertViewController: UIViewController {
    static let nibName = "DisruptMeditationAlertViewController"
    
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    @IBOutlet weak var updateHistorySwitch: UISwitch!
    @IBOutlet weak var yesButton: UIButton!
    
    
    var meditationService: MeditationService!
    
    var isFinishMeditation: Bool = true {
        didSet {
            updateHistorySwitch.isOn = isFinishMeditation
            setTexts(finish: isFinishMeditation)
        }
    }
    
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
        updateHistorySwitch.isOn = isFinishMeditation
        
        // Reset the fill width from yes button
        
        setTexts(finish: isFinishMeditation)
        
        // Set Interface Style
        self.overrideUserInterfaceStyle = UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        
        updateHistorySwitch.isOn = !updateHistorySwitch.isOn
        isFinishMeditation = updateHistorySwitch.isOn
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
        if isFinishMeditation {
            meditationService.prefinish()
        } else {
            meditationService.cancel()
        }
    
        self.dismiss(animated: true, completion: nil)
        meditationService.isInterrupted = false
    }
    
    @IBAction func noButtonPressed(_ sender: UIButton) {
        meditationService.resume()
        self.dismiss(animated: true, completion: nil)
        meditationService.isInterrupted = false
    }
    
    private func setTexts(finish: Bool) {
        let meditationDuration = Utils.toMinuteOrSecondsString(meditationService.totalDuration)
    
        if finish {
            titleText = "meditation_finish_title".localized()
            bodyText = String(format: "meditation_finish_body_format".localized(), meditationDuration)
        } else {
            titleText = "meditation_cancel_title".localized()
            bodyText = String(format: "meditation_cancel_body_format".localized(), meditationDuration)
        }
    }
    
    @IBAction func switchHistoryValueChanged(_ sender: UISwitch) {
        isFinishMeditation = sender.isOn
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
