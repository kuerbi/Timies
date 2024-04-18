//
//  EmotionBuyPremiumViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 17.04.24.
//

import UIKit

class EmotionBuyPremiumViewController: UIViewController {
    @IBOutlet weak var bodyView: UIView!
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: EmotionBuyPremiumViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        bodyView.layer.cornerRadius = K.cornerRadius
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        guard let touch = touches.first else { return }
        
        let touchPoint = touch.location(in: self.view)
        
        if !bodyView.frame.contains(touchPoint) {
            dismiss(animated: true)
        }
    }


    @IBAction func buyButtonTouchUpInside(_ sender: UIButton) {
        InAppPurchaseManager.shared.purchase(product: .premium) {
            self.dismiss(animated: true)
        }
    }
}
