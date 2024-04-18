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
            let currentDate = Date()
            
            let calendar = Calendar.current
                        
            let components: Set<Calendar.Component> = [.year, .month, .day]
            
            let date1Components = calendar.dateComponents(components, from: currentDate)
            let date2Components = calendar.dateComponents(components, from: lastMeditated)

            let dateComponent = calendar.dateComponents([.day], from: currentDate, to: lastMeditated)
            
            if let date1Only = calendar.date(from: date1Components),
               let date2Only = calendar.date(from: date2Components) {
                
                let dateDifference = calendar.dateComponents([.day], from: date2Only, to: date1Only)
                let daysDifference = dateDifference.day ?? 0
                
                if daysDifference == 0 {
                    return "Today".localized()
                } else if daysDifference == 1 {
                    return "Yesterday".localized()
                } else if daysDifference > 1 && daysDifference <= 14 {
                    return String(format: "days_ago_format".localized(), daysDifference)
                } else {
                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "date_history_format".localized()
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
