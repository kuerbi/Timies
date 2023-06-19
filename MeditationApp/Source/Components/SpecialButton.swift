//
//  SpecialButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class SpecialButton: UIButton {
    override var isHighlighted: Bool {
        didSet {
            updateBorderColor()
        }
    }
    
    var cornerRadius: CGFloat = 16.0 {
        didSet {
            layer.cornerRadius = cornerRadius
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        setupAppearance()
    }
    
    override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        let isTracking = super.beginTracking(touch, with: event)

        print("TRACKING BEGIN")
        updateBorderColor()
        return isTracking
    }

    override func endTracking(_ touch: UITouch?, with event: UIEvent?) {
        super.endTracking(touch, with: event)
        
        if let touchLocation = touch?.location(in: superview) {
            if !frame.contains(touchLocation) {
                print("DO NOTHING")
            } else {
                print("OK")
            }
        }
                
        updateBorderColor()
    }
    
    private func setupAppearance() {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = 2.0
        
        addHalfFillBackground(firstColor: UIColor.red, secondColor: UIColor.yellow, startPoint: CGPoint(x: 0, y: 0.5), endPoint: CGPoint(x: 1, y: 0.5))
        
        updateBorderColor()
    }
    
    private func updateBorderColor() {
        layer.borderColor = (isHighlighted || isTracking) ? tintColor.withAlphaComponent(0.5).cgColor : tintColor.cgColor
    }
    
    func addHalfFillBackground(firstColor: UIColor, secondColor: UIColor, startPoint: CGPoint, endPoint: CGPoint) {
            let gradientLayer = CAGradientLayer()
            gradientLayer.frame = bounds
            gradientLayer.colors = [firstColor.cgColor, secondColor.cgColor]
            gradientLayer.locations = [0.0, 0.5] // Adjust the locations as needed
            gradientLayer.cornerRadius = cornerRadius
            
            let maskLayer = CAShapeLayer()
        maskLayer.path = UIBezierPath(rect: CGRect(x: bounds.minX, y: bounds.minY, width: bounds.width * 0.50, height: bounds.height)).cgPath
            gradientLayer.mask = maskLayer
            
            layer.insertSublayer(gradientLayer, at: 0)
        }
}
