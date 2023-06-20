//
//  GradientButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

class GradientButton: UIButton {
    let cornerRadius = 16.0
    
    override func draw(_ rect: CGRect) {
        print(#function)
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = bounds
        gradientLayer.colors = [UIColor(named: "Positive")!.cgColor, UIColor(named: "PositiveGradient")!.cgColor]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0, y: 1)
        gradientLayer.cornerRadius = cornerRadius
        layer.insertSublayer(gradientLayer, at: 0)
        
        layer.cornerRadius = cornerRadius
                
        tintColor = UIColor.white
    }
}
