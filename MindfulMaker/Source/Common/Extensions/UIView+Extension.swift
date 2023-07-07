//
//  UIView+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 01.07.23.
//

import UIKit

extension UIView {
    func hideWithAnimation() {
        UIView.animate(withDuration: 0.25) {
            self.alpha = 0.0
            Timer.scheduledTimer(withTimeInterval: 0.25, repeats: false) { Timer in
                self.isHidden = true
            }
        }
    }
    
    func showWithAnimation() {
        self.isHidden = false
        self.alpha = 0.0
        
        UIView.animate(withDuration: 0.25) {
            self.alpha = 1.0
        }
    }
}
