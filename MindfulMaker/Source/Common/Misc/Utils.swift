//
//  Utils.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import UIKit

final class Utils {
    /// Expects an Integer in seconds and returns "00:00"
    /// Example: SecondsToClockFormat(60) returns "01:00"
    static func secondsToClockFormat(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = durationInMinutes(seconds)
        let remainingSeconds = durationInSeconds(seconds)
        
        if hours == 0 {
            return String(format: "%02d:%02d", minutes, remainingSeconds)
        } else {
            return String(format: "%2d:%02d:%02d", hours, minutes, remainingSeconds)
        }
    }
    
    static func durationInSeconds(_ duration: Int) -> Int {
        return (duration % 3600) % 60
    }
    
    static func durationInMinutes(_ duration: Int) -> Int {
        return (duration % 3600) / 60
    }
    
    static func toMinuteOrSecondsString(_ seconds: Int) -> String {
        if seconds < 60 {
            if seconds == 0 {
                return "zero_seconds".localized()
            } else if seconds == 1 {
                return "one_second".localized()
            } else {
                return String(format: "seconds_format".localized(), seconds)
            }
        } else {
            let minutes = seconds / 60
            let r = seconds % 60
            
            if r == 0 {
                if minutes == 0 {
                    return "zero_minutes".localized()
                } else if minutes == 1 {
                    return "one_minute".localized()
                } else {
                    return String(format: "minutes_format".localized(), minutes)
                }
            } else {
                return String(format: "minutes_and_seconds".localized(), minutes, r)
            }
          
            
        }
    }
    
    // DEPRECATED
    static func soundNameToAudioData(_ name: String) -> Data? {
        return NSDataAsset(name: name)?.data
    }
}
