//
//  DialogViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.04.24.
//

import Foundation
import UIKit

class DialogViewController: UIViewController {
    var blurEffectView: UIVisualEffectView?
    var completion: (() -> Void)?
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: DialogViewController.self))
       
        self.modalPresentationStyle = .overFullScreen
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func show(completion: (() -> Void)? = nil) {
        self.completion = completion
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
          view.alpha = 0.5
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        self.completion?()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white.withAlphaComponent(0.5)
        
       // setupBlur()
    }
    
    private func setupBlur() {
        // Create a UIBlurEffect with the desired style
        let blurEffect = UIBlurEffect(style: .prominent)
        
        // Create a UIVisualEffectView with the blur effect
        blurEffectView = UIVisualEffectView(effect: blurEffect)
        
        // Set the frame of the blur effect view to match the bounds of the parent view
        blurEffectView?.frame = view.frame
        
        // Add the blur effect view as a subview
        
        if let blurEffectView = blurEffectView {
            view.addSubview(blurEffectView)
        }
    }
}
