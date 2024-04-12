//
//  HistoryRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.04.24.
//

import RealmSwift

 class SessionRepositoryImpl: RealmRepository, SessionRepository {
    private func loadObjects() -> Results<SessionObject> {
        return realm.objects(SessionObject.self).sorted(byKeyPath: "startDate", ascending: false)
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
