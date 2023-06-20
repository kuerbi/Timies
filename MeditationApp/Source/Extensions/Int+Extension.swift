//
//  Int+Extension.swift
//  MeditationApp
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation

extension Int {
    
    func asClockString() -> String {
        let hours = self / 3600
        let minutes = (self % 3600) / 60
        let remainingSeconds = (self % 3600) % 60
        
        if hours == 0 {
            return String(format: "%02d:%02d", minutes, remainingSeconds)
        } else {
            return String(format: "%2d:%02d:%02d", hours, minutes, remainingSeconds)
        }
    }
    
}
