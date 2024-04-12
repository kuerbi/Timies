//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

final class StatsRepositoryImpl: RealmRepository, StatsRepository {
    private func loadObjects() -> Results<SessionObject> {
        return realm.objects(SessionObject.self).sorted(byKeyPath: "startDate", ascending: false)
    }
    
    func loadStats() -> MeditationStats {
        let objects = loadObjects()
 
        if objects.count == 0 {
            return MeditationStats.empty()
        } else {
            let lastMeditated = objects.first!.startDate
            let sessions = objects.count
            let totalMeditationTime = objects.reduce(0) { $0 + $1.duration }
            
            return MeditationStats(
                lastMeditated: lastMeditated,
                sessions: sessions,
                totalMeditationTime: totalMeditationTime
            )
        }
    
    }
}
