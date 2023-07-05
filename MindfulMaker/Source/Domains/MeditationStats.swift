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
            let dateComponent = calendar.dateComponents([.day], from: Date(), to: lastMeditated)
            
            if let daysDifference = dateComponent.day {
                if daysDifference == 0 {
                    return "Today".localized()
                } else if daysDifference == 1 {
                    return "Yesterday".localized()
                } else if daysDifference > 1 && daysDifference <= 14 {
                    return String(format: "days_ago_format".localized(), daysDifference)
                } else {
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "date_format".localized()
                    return dateFormatter.string(from: lastMeditated)
                }
            }
        }
        
        return "Not Yet".localized()
    }
    
    var sessionValue: String {
        return "\(sessions)"
    }
    
    var totalMeditationTimeValue: String {
        return Utils.toMinuteOrSecondsString(totalMeditationTime)
    }
}
