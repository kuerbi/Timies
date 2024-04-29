//
//  TimiesSlider.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.04.24.
//

import UIKit

class TimiesSlider: UISlider {
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        
        setupView()
    }
        
    private func setupView() {
        maximumTrackTintColor = K.Colors.timeViewColor
        minimumTrackTintColor = K.Colors.timeViewTintColor
    }
}
