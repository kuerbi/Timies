//
//  SpecialButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class SpecialButton: UIButton {
    var overlayLabel: UILabel = UILabel()
    var gradientLayer: CAGradientLayer = CAGradientLayer()
    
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
        
        addHalfFillBackground(firstColor: UIColor(named: "Positive")!, secondColor: UIColor(named: "Positive")!, startPoint: CGPoint(x: 0, y: 0.5), endPoint: CGPoint(x: 1, y: 0.5))
        
        fillWidth(percentage: 0.75)
        
        updateBorderColor()
    }
    
    private func updateBorderColor() {
        layer.borderColor = (isHighlighted || isTracking) ? tintColor.withAlphaComponent(0.5).cgColor : tintColor.cgColor
    }
    
    func fillWidth(percentage: CGFloat) {
        let maskForGradientLayer = CAShapeLayer()
        
        var leftPosition = overlayLabel.layer.position.x - overlayLabel.layer.frame.width / 2
        
        let widthForLayer = bounds.width * percentage
        maskForGradientLayer.path = UIBezierPath(rect: CGRect(x: bounds.minX, y: bounds.minY, width: widthForLayer, height: bounds.height)).cgPath
        gradientLayer.mask = maskForGradientLayer
        
        let widthForLabel = widthForLayer - leftPosition
                
        let maskForLabelLayer = CAShapeLayer()
        maskForLabelLayer.path = UIBezierPath(rect: CGRect(x: overlayLabel.bounds.minX, y: overlayLabel.bounds.minY, width: widthForLabel, height: overlayLabel.bounds.height)).cgPath
        overlayLabel.layer.mask = maskForLabelLayer
    }
    
    func addHalfFillBackground(firstColor: UIColor, secondColor: UIColor, startPoint: CGPoint, endPoint: CGPoint) {
        gradientLayer.frame = bounds
        gradientLayer.colors = [firstColor.cgColor, secondColor.cgColor]
        gradientLayer.locations = [0.0, 0.5] // Adjust the locations as needed
        gradientLayer.cornerRadius = cornerRadius
    
        layer.insertSublayer(gradientLayer, at: 0)
    
        setupLabel()
    }
    
    private func setupLabel() {
        overlayLabel.text = titleLabel?.text
        overlayLabel.textAlignment = .center
        overlayLabel.textColor = .white
        overlayLabel.translatesAutoresizingMaskIntoConstraints = false
        overlayLabel.font = titleLabel?.font
        
        addSubview(overlayLabel)
        
        // Set up Auto Layout constraints to center the label
        NSLayoutConstraint.activate([
            overlayLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            overlayLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
    }
}
