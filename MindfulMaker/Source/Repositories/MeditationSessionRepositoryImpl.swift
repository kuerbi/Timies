//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

final class MeditationSessionRepositoryImpl: RealmRepository, MeditationSessionRepository {
    var cachedObjects: Results<MeditationSessionObject>?
    
    private func loadObjects() -> Results<MeditationSessionObject> {
        if cachedObjects != nil {
           print("Got Meditation Session from cache")
           return cachedObjects!
        } else {
            print("Got Meditation Session from realm")
            cachedObjects = realm.objects(MeditationSessionObject.self).sorted(byKeyPath: "startDate", ascending: false)
        }
        
        return cachedObjects!
    }
    
    func loadStats() -> MeditationStats {
        let objects = loadObjects()
 
        if objects.count == 0 {
            return MeditationStats.empty()
        } else {
            // TODO: We could cache this data too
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
        let meditationSessionObject = MeditationSessionObject()
        
        meditationSessionObject.meditationId = meditationSession.meditationId
        meditationSessionObject.duration = meditationSession.duration
        meditationSessionObject.mood = meditationSession.mood
 
        try! realm.write {
            realm.add(meditationSessionObject)
            cachedObjects = nil
        }
    }
}
