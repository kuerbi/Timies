//
//  MeditationStats.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.06.23.
//

import Foundation

struct MeditationStats {
    private(set) var lastMeditated: Date?
    private(set) var sessions: Int
    private(set) var totalMeditationTime: Seconds
    
    static func empty() -> MeditationStats {
        return MeditationStats(lastMeditated: nil, sessions: 0, totalMeditationTime: 0)
    }
    
    var lastMeditatedValue: String {
        if let lastMeditated = lastMeditated {
            let calendar = Calendar.current
            
            let dateComponent = calendar.dateComponents([.day], from: lastMeditated, to: Date())
            
            if let daysDifference = dateComponent.day {
                if daysDifference == 0 {
                    return "Today"
                } else if daysDifference == 1 {
                    return "Yesterday"
                } else if daysDifference > 1 && daysDifference <= 14 {
                    return "\(daysDifference) days ago"
                } else {
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "yyyy-MM-dd"
                    return dateFormatter.string(from: lastMeditated)
                }
            }
        }
        
        return "Not Yet"
    }
    
    var sessionValue: String {
        return "\(sessions)"
    }
    
    var totalMeditationTimeValue: String {
        return Utils.toMinuteOrSecondsString(totalMeditationTime)
    }
}
