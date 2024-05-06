//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift
import Foundation

final class StatsRepositoryImpl: RealmRepository, StatsRepository {
    var lastMeditated: Date?
    
    private func loadObjects() -> Results<SessionObject> {
        return realm.objects(SessionObject.self).sorted(byKeyPath: "startDate")
    }
    
    func loadStats() -> MeditationStats {
        let objects = loadObjects()
 
        if objects.count == 0 {
            return MeditationStats.empty()
        } else {
            let last = objects.last!
            let first = objects.first!
            
            lastMeditated = last.startDate
            
            return MeditationStats(
                firstMeditation: first.startDate,
                lastMeditated: lastMeditated,
                sessions: objects.count,
                lastSessionDuration: TimeInterval(last.duration),
                longestSessionDuration: calculateLongestSessionDuration(objects),
                currentStreak: calculateCurrentStreak(objects),
                longestStreak: calculateLongestStreak(objects),
                lastMood: last.mood,
                mostCommonMood: calculateMostCommonMood(objects),
                totalMeditationTime: objects.reduce(0) { $0 + $1.duration }
            )
        }
    
    }
    
    private func calculateLongestSessionDuration(_ objects:  Results<SessionObject>) -> Seconds {
        guard objects.count > 0 else { return 0 }
        guard var longestSessionDuration = objects.first?.duration else { return 0 }
        
        objects.forEach { sessionObject in
            if longestSessionDuration < sessionObject.duration {
                longestSessionDuration = sessionObject.duration
            }
        }
        
        return longestSessionDuration
    }
    
    private func calculateCurrentStreak(_ objects:  Results<SessionObject>) -> Seconds {
        guard objects.count > 0 else { return 0 }
                
        var lastMeditatedToday = false
        
        if let lastMeditated = lastMeditated {
            lastMeditatedToday = lastMeditated.isToday
        }
        
        if objects.count == 1 {
            return lastMeditatedToday ? 1 : 0
        }
        
        var currentStreakCounter = lastMeditatedToday ? 1 : 0
        
        for i in 0...objects.count - 2 {
            let date1 = objects[i].startDate
            let date2 = objects[i+1].startDate
            
            if isOneDayApart(date1: date1, date2: date2) {
                currentStreakCounter += 1
            } else {
                currentStreakCounter = 0
            }
        }
        
        return currentStreakCounter == 0 ? (lastMeditatedToday ? 1 : 0) : currentStreakCounter
    }
    
    private func calculateLongestStreak(_ objects:  Results<SessionObject>) -> Seconds {
        guard objects.count > 0 else { return 0 }
        
        var lastMeditatedToday = false
        
        if let lastMeditated = lastMeditated {
            lastMeditatedToday = lastMeditated.isToday
        }
        
        var currentStreakCounter = lastMeditatedToday ? 1 : 0
        var longestStreakCounter = currentStreakCounter
        
        if objects.count == 1 {
            return lastMeditatedToday ? 1 : 0
        }
        
        for i in 0...objects.count - 2 {
            let date1 = objects[i].startDate
            let date2 = objects[i+1].startDate
            
            if isOneDayApart(date1: date1, date2: date2) {
                currentStreakCounter += 1
                
                if currentStreakCounter > longestStreakCounter {
                    longestStreakCounter = currentStreakCounter
                }
            } else {
                currentStreakCounter = 1
            }
        }
    
        return longestStreakCounter
    }
    
    private func calculateMostCommonMood(_ objects:  Results<SessionObject>) -> Int {
        guard objects.count > 0 else { return 0 }
        
        var moodCounters: [Int] = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
        
        objects.forEach { sessionObject in
            moodCounters[sessionObject.mood] += 1
        }
        
        guard let index = moodCounters.indices.max(by: { moodCounters[$0] < moodCounters[$1] }) else { return 0 }
        
        return index
    }

    
    private func isOneDayApart(date1: Date, date2: Date) -> Bool {
        let calendar = Calendar.current
        return calendar.isDate(date2, inSameDayAs: calendar.date(byAdding: .day, value: 1, to: date1)!)
    }
}
