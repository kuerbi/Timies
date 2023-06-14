//
//  CircularPickerView.swift
//  MeditationApp
//
//  Created by Michael Golenia on 14.06.23.
//

import UIKit

class CircularPickerView: UIPickerView {
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.mask = createCircularMask()
    }
    
    private func createCircularMask() -> CAShapeLayer {
        let maskLayer = CAShapeLayer()
        maskLayer.path = UIBezierPath(ovalIn: bounds).cgPath
        return maskLayer
    }
}
