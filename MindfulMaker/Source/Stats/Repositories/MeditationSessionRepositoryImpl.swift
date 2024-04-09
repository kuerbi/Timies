//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

final class MeditationSessionRepositoryImpl: RealmRepository, MeditationSessionRepository {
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
    
    func loadAllSessions() -> [MeditationSession] {
        let objects = loadObjects()

        return objects.map { object in
            return MeditationSessionDTO.fromObject(object).toDomain()
        }
    }
    
    func save(meditationSession: MeditationSession) {
        let meditationSessionObject = SessionObject()
        
        meditationSessionObject.meditationId = meditationSession.meditationId
        meditationSessionObject.duration = meditationSession.duration
        meditationSessionObject.mood = meditationSession.mood
        meditationSessionObject.name = meditationSession.name
 
        try! realm.write {
            realm.add(meditationSessionObject)
        }
    }
}
