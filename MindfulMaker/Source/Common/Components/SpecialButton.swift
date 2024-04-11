//
//  SpecialButton.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 19.06.23.
//

import UIKit

class SpecialButton: BorderedButton {
    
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
        
        addOverlayLayer()
        setupLabel()
    }
        
    private func initButton() {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = 2.0
        fillLevel = 0.0
        
        addOverlayLayer()
        setupLabel()
        
        addTarget(self, action: #selector(touchDown(_:)), for: .touchDown)
        addTarget(self, action: #selector(touchUpInside(_:)), for: .touchUpInside)
        addTarget(self, action: #selector(touchUpOutside(_:)), for: .touchUpOutside)
    }
    
    private func fillButtonAnimation(positive: Bool, seconds: CGFloat) {
        let timeInterval = 0.01

        self.timer?.invalidate()
        self.timer = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: true, block: { timer in
            if positive {
                self.fillLevel += (self.bounds.width / seconds) * timeInterval
                
                if self.fillLevel >= self.bounds.width {
                    timer.invalidate()
                    // Do not end the touch here
                    //  self.touchesEndedFinished()
                }
            } else {
                self.fillLevel -= (self.bounds.width / seconds) * timeInterval
                
                if self.fillLevel >= self.bounds.width {
                    timer.invalidate()
                }
            }
        })
        
    }
    
    @objc func touchDown(_ sender: UIButton) {
        fillLevel = 0.0
        fillButtonAnimation(positive: true, seconds: fillSeconds)
    }
        
    @objc func touchUpInside(_ sender: UIButton) {
        print("TOUCH UP INSIDE")
        timer?.invalidate()
        
        if fillLevel >= bounds.width {
            touchesEndedFinished()
        } else {
            fillButtonAnimation(positive: false, seconds: fillSeconds / 2)
        }
    }
    
    @objc func touchUpOutside(_ sender: UIButton) {
        timer?.invalidate()
        
        fillButtonAnimation(positive: false, seconds: fillSeconds / 2)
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
        
        if let superviewLayer = overlayLayer.superlayer {
            if overlayLayer.superlayer === superviewLayer {
               // overlayLabel.removeFromSuperview()
            }
        }
            
        layer.insertSublayer(overlayLayer, at: 0)
    }
    
    private func setupLabel() {
        overlayLabel.text = titleLabel?.text
        overlayLabel.textAlignment = .center
        overlayLabel.textColor = K.Colors.myWhite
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
        
        removeTarget(self, action: #selector(touchDown(_:)), for: .touchDown)
        removeTarget(self, action: #selector(touchUpInside(_:)), for: .touchUpInside)
        removeTarget(self, action: #selector(touchUpOutside(_:)), for: .touchUpOutside)
    }
}
