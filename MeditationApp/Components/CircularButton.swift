//
//  CircularButton.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import UIKit

class CircularButton: UIButton {
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.width / 2
        clipsToBounds = true
    }
}
