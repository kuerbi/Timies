//
//  SpecialButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class SpecialButton: UIButton {
    
    // The number of seconds it will take to fill the button
    var fillSeconds: TimeInterval = 0.5
    var touchesEndedFinished: () -> Void = {}
    
    private var overlayLayer: CALayer = CALayer()
    private var overlayLabel: UILabel = UILabel()
    private var timer: Timer?
    
    private var fillLevel: CGFloat = 0.0 {
        didSet {
            fill(level: fillLevel)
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
        initButton()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initButton()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        updateBorderColor()
        addOverlayLayer()
        setupLabel()
    }
        
    private func initButton() {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = 2.0
        fillLevel = 0.0
        
        addOverlayLayer()
        setupLabel()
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
                    }
                }
        }
    }
    
    private func updateBorderColor() {
        layer.borderColor = (isHighlighted || isTracking) ? tintColor.withAlphaComponent(0.5).cgColor : tintColor.cgColor
    }
    
    func fill(level: CGFloat) {
        let leftPosition = overlayLabel.layer.position.x - overlayLabel.layer.frame.width / 2
        
        let maskForGradientLayer = CAShapeLayer()
        maskForGradientLayer.path = UIBezierPath(rect: CGRect(x: bounds.minX, y: bounds.minY, width: level, height: bounds.height)).cgPath
        overlayLayer.mask = maskForGradientLayer
        
        let widthForLabel = level - leftPosition

        let maskForLabelLayer = CAShapeLayer()
        maskForLabelLayer.path = UIBezierPath(rect: CGRect(x: overlayLabel.bounds.minX, y: overlayLabel.bounds.minY, width: widthForLabel, height: overlayLabel.bounds.height)).cgPath
        overlayLabel.layer.mask = maskForLabelLayer
    }
    
    func addOverlayLayer() {
        overlayLayer.frame = bounds
        overlayLayer.backgroundColor = tintColor.cgColor
        overlayLayer.cornerRadius = cornerRadius
        overlayLabel.removeFromSuperview()
    
        layer.insertSublayer(overlayLayer, at: 0)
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
    
    deinit {
        timer?.invalidate()
        timer = nil
    }
}
