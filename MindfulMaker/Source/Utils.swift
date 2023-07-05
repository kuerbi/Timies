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
                return "0 seconds"
            } else if seconds == 1 {
                return "1 second"
            } else {
                return String(format: "%1d seconds", seconds)
            }
        } else {
            let minutes = seconds / 60
            let r = seconds % 60
            
            if r == 0 {
                if minutes == 0 {
                    return "0 minutes"
                } else if minutes == 1 {
                    return "1 minute"
                } else {
                    return String(format: "%1d minutes", minutes)
                }
            } else {
                return String(format: "%1d min %1d sec", minutes, r)
            }
          
            
        }
    }
    
    // DEPRECATED
    static func soundNameToAudioData(_ name: String) -> Data? {
        return NSDataAsset(name: name)?.data
    }
}
