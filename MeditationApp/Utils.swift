//
//  Utils.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

class Utils {
    /// Expects an Integer in seconds and returns "00:00"
    /// Example: SecondsToClockFormat(60) returns "01:00"
    static func secondsToClockFormat(_ seconds: Int) -> String {
        let numberLeft = Int(seconds / 60)
        let numberRight = seconds % 60 
        
        let firstDigit = numberLeft < 10 ? "0\(numberLeft)" : "\(numberLeft)"
        let secondDigit = numberRight < 10 ? "0\(numberRight)" : "\(numberRight)"
        
        return "\(firstDigit):\(secondDigit)"
    }
}
