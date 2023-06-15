//
//  CircularButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 15.06.23.
//

import UIKit

class CircularButton: UIButton {
    override func layoutSubviews() {
        super.layoutSubviews()
        
        // Set the button's appearance
        setupAppearance()
    }
    
    private func setupAppearance() {
        // Make the button circular
        layer.cornerRadius = bounds.height / 2
        
        // Add a border stroke
        layer.borderWidth = 2.0
        layer.borderColor = tintColor.cgColor
    }
}
