//
//  SpecialButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class SpecialButton: UIButton {
    private var overlayLabel: UILabel = UILabel()
    
    // The number of seconds it will take to fill the button
    var fillSeconds: TimeInterval = 0.5
    
    private var gradientLayer: CAGradientLayer = CAGradientLayer()
    
    private var timer: Timer?
    
    var touchesEndedFinished: () -> Void = {}
    
    private var fillLevel: CGFloat = 0.0 {
        didSet {
            fillWidth(width: fillLevel)
        }
    }
    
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
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        fillLevel = 0.0
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        fillLevel = 0.0
        setupAppearance()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        setupAppearance()
    }
    
    deinit {
        timer?.invalidate()
        timer = nil
    }
    
    override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        let isTracking = super.beginTracking(touch, with: event)
        let timeInterval = 0.01
        
        fillLevel = 0.0
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: true, block: { timer in
            self.fillLevel += (self.bounds.width / self.fillSeconds) * timeInterval
   
            if self.fillLevel >= self.bounds.width {
                timer.invalidate()
            }
        })
        
        updateBorderColor()
        
        return isTracking
    }

    override func endTracking(_ touch: UITouch?, with event: UIEvent?) {
        super.endTracking(touch, with: event)
        
        timer?.invalidate()

        if let touchLocation = touch?.location(in: superview) {
            if !frame.contains(touchLocation) {
                fillLevel = 0.0
            } else {
                if fillLevel < bounds.width {
                    fillLevel = 0.0
                } else {
                    touchesEndedFinished()
                }
            }
        }
                
        updateBorderColor()
    }
        
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesMoved(touches, with: event)
        
        if let touch = touches.first {
             let touchLocation = touch.location(in: superview)
                if !frame.contains(touchLocation) {
                    if timer!.isValid {
                         fillLevel = 0.0
                         timer?.invalidate()
                         print("FOOO")
                     }
                }
            
        }
    }
    
    private func setupAppearance() {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = 2.0
        
        addGradientLayer(firstColor: UIColor(named: "Positive")!, secondColor: UIColor(named: "Positive")!, startPoint: CGPoint(x: 0, y: 0.5), endPoint: CGPoint(x: 1, y: 0.5))
        
        updateBorderColor()
    }
    
    private func updateBorderColor() {
        layer.borderColor = (isHighlighted || isTracking) ? tintColor.withAlphaComponent(0.5).cgColor : tintColor.cgColor
    }
    
    func fillWidth(width: CGFloat) {
        let maskForGradientLayer = CAShapeLayer()
        
        let leftPosition = overlayLabel.layer.position.x - overlayLabel.layer.frame.width / 2
        
        let widthForLayer = width
        maskForGradientLayer.path = UIBezierPath(rect: CGRect(x: bounds.minX, y: bounds.minY, width: widthForLayer, height: bounds.height)).cgPath
        gradientLayer.mask = maskForGradientLayer
        
        let widthForLabel = widthForLayer - leftPosition
        
        let maskForLabelLayer = CAShapeLayer()
        maskForLabelLayer.path = UIBezierPath(rect: CGRect(x: overlayLabel.bounds.minX, y: overlayLabel.bounds.minY, width: widthForLabel, height: overlayLabel.bounds.height)).cgPath
        overlayLabel.layer.mask = maskForLabelLayer
    }
    
    func addGradientLayer(firstColor: UIColor, secondColor: UIColor, startPoint: CGPoint, endPoint: CGPoint) {
        gradientLayer.frame = bounds
        gradientLayer.colors = [firstColor.cgColor, secondColor.cgColor]
        gradientLayer.locations = [0.0, 0.5]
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
