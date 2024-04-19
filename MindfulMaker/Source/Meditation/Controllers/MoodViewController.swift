//
//  MoodViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 14.04.24.
//

import UIKit
import SwinjectStoryboard

class MoodViewController: UIViewController {
    var changeMood: ((_: Int) -> Void)?
    
    @IBOutlet var premiumButtons: [UIButton]!
    
    var hasPremium: Bool = false
    
    private var observer: Any?
    var moodService: MoodService!
    
    static func instance() -> MoodViewController? {
        return SwinjectStoryboard.defaultContainer.resolve(self)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        preferredContentSize.height = 482

        hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
        
        if !hasPremium {
            premiumButtons.forEach { $0.alpha = 0.5 }
        }
                
        observer = NotificationCenter.default.addObserver(forName: K.Notifications.inAppPurchasedNotification, object: nil, queue: nil) { notification in
            self.hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
            self.premiumButtons.forEach { $0.alpha = 1.0 }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // view.sizeThatFits(preferredContentSize)
        view.sizeToFit()
    }
    
    
    deinit {
        if let observer = observer {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    init() {
        super.init(nibName: MoodViewController.identifier, bundle: Bundle(for: MoodViewController.self))
    }

    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
    
    
    @IBAction func noAnswerTapped(_ sender: UIButton) {
        let _  = moodService.getMoodById(id: 0)
        changeMood?(0)

        dismiss(animated: true)
    }
    
    @IBAction func moodButtonTouchUpInside(_ sender: UIButton) {
        let moodId = sender.tag
        
        guard let mood = moodService.getMoodById(id: moodId) else { return }
            if hasPremium {
                changeMood?(moodId)
                dismiss(animated: true)
                return
            }
            
            if !mood.isPremium && !hasPremium {
                changeMood?(moodId)
                dismiss(animated: true)
                return
            }
            
            if mood.isPremium && !hasPremium {
                let vc = BuyPremiumDialogViewController()
                present(vc, animated: true)
            }
    }
    
    
}
