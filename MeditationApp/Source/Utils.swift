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
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let remainingSeconds = (seconds % 3600) % 60
        
        if hours == 0 {
            return String(format: "%02d:%02d", minutes, remainingSeconds)
        } else {
            return String(format: "%2d:%02d:%02d", hours, minutes, remainingSeconds)
        }
    }
    
    static func toMinuteString(_ seconds: Int) -> String {
        let minutes = seconds / 60
        
        if minutes == 0 {
            return "0 Minutes"
        } else if minutes == 1 {
            return "1 Minute"
        } else {
            return String(format: "%2d Minutes", minutes)
        }
    }
    
    static func soundNameToURL(_ name: String, withExtension: String = "mp3") -> URL? {
        return Bundle.main.url(forResource: name, withExtension: withExtension, subdirectory: "Assets/Sounds")
    }
}
