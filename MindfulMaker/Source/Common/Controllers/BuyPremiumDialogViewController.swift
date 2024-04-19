//
//  EmotionBuyPremiumViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 17.04.24.
//

import UIKit

class BuyPremiumDialogViewController: UIViewController {
    @IBOutlet weak var bodyView: UIView!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    
    var finished: ((Bool) -> Void)?
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: BuyPremiumDialogViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    func configure(title: String?, body: String?) {
        titleLabel.text = title
        bodyLabel.text = body
    }
    
    func configure(body: String?) {
        bodyLabel.text = body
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
            self.finished?(false)
        }
    }


    @IBAction func buyButtonTouchUpInside(_ sender: UIButton) {
        InAppPurchaseManager.shared.purchase(product: .premium) { success in
            if (success) {
                self.finished?(InAppPurchaseManager.shared.hasPurchased(product: .premium))
            } else {
                let alert = UIAlertController(title: "Error", message: "The product with the productIdentifier \(Product.premium.rawValue) cannot be found in storekit. Got the In-App purchase rejected?", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "OK".localized(), style: .default, handler: { _ in
                    alert.dismiss(animated: true)
                }))
                
                self.present(alert, animated: true)
            }
            
            self.dismiss(animated: true)
        }
    }
}
