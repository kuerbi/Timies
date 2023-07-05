//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

final class MeditationSessionRepositoryImpl: RealmRepository, MeditationSessionRepository {
    func loadStats() -> MeditationStats {
        let objects = realm.objects(MeditationSessionObject.self).sorted(byKeyPath: "startDate")
   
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
        let objects = realm.objects(MeditationSessionObject.self).sorted(byKeyPath: "startDate", ascending: false)

        return objects.map { object in
            return MeditationSessionDTO.fromObject(object).toDomain()
        }
    }
    
    func save(meditationSession: MeditationSession) {
        let meditationSessionObject = MeditationSessionObject()
        
        meditationSessionObject.meditation = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditationSession.meditation.id)
        meditationSessionObject.duration = meditationSession.duration
        meditationSessionObject.mood = meditationSession.mood
 
        try! realm.write {
            realm.add(meditationSessionObject)
        }
    }
}
