//
//  CircularButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 15.06.23.
//

import UIKit

class BorderedButton: UIButton {
    override var isHighlighted: Bool {
        didSet {
            updateBorderColor()
        }
    }
    
    override var isEnabled: Bool {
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
        updateBorderColor()
        return isTracking
    }
    
    override func endTracking(_ touch: UITouch?, with event: UIEvent?) {
        super.endTracking(touch, with: event)
        updateBorderColor()
    }
    
    private func setupAppearance() {
        layer.cornerRadius = 16
        layer.borderWidth = 2.0
        
        updateBorderColor()
    }
    
    private func updateBorderColor() {
        if isEnabled {
            layer.borderColor = (isHighlighted || isTracking) ? tintColor.withAlphaComponent(0.5).cgColor : tintColor.cgColor
        } else {
            layer.borderColor = titleColor(for: .disabled)?.cgColor
        }
    }
}
