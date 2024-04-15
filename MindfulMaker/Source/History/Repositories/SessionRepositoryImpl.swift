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
    
    func save(meditationSession: MeditationSession?) {
        guard let meditationSession = meditationSession else { return }
        
        let meditationSessionObject = SessionObject()
        
        meditationSessionObject.id = meditationSession.id
        meditationSessionObject.meditationId = meditationSession.meditationId
        meditationSessionObject.startDate = meditationSession.startDate
        meditationSessionObject.endDate = meditationSession.endDate
        meditationSessionObject.duration = meditationSession.duration
        meditationSessionObject.mood = meditationSession.mood
        meditationSessionObject.name = meditationSession.name
 
        try! realm.write {
            realm.add(meditationSessionObject)
        }
    }
    
    func update(meditationSession: MeditationSession?) {
        guard let meditationSession = meditationSession else { return }

        let object = realm.object(ofType: SessionObject.self, forPrimaryKey: meditationSession.id)
        
        try! realm.write {
            object?.mood = meditationSession.mood
            object?.duration = meditationSession.duration
            
            // TODO: UPDATE NOTES
            print("UPDATE SESSION: \(meditationSession.endDate)")
            
            object?.endDate = meditationSession.endDate
        }
    }
    
    func delete(byId id: String) {
        guard let object = realm.object(ofType: SessionObject.self, forPrimaryKey: id) else { return }

        try! realm.write {
            realm.delete(object)
        }
    }
    
    func count(byMeditation meditation: Meditation) -> Int {
        let objects = realm.objects(SessionObject.self).filter { $0.meditationId == meditation.id }
        
        return  objects.count
    }

    
}
