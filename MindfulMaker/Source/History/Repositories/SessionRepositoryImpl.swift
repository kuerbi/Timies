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
    
    var count: Int {
        realm.objects(SessionObject.self).count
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
        meditationSessionObject.name = meditationSession.name
        meditationSessionObject.startDate = meditationSession.startDate
        meditationSessionObject.endDate = meditationSession.endDate
        meditationSessionObject.duration = meditationSession.duration
        meditationSessionObject.mood = meditationSession.mood
        meditationSessionObject.numPaused = meditationSession.numPaused
        meditationSessionObject.canceled = meditationSession.canceled
        meditationSessionObject.cancelReason = meditationSession.canceledReason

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
            object?.endDate = meditationSession.endDate
            object?.numPaused = meditationSession.numPaused
            object?.canceled = meditationSession.canceled
            object?.cancelReason = meditationSession.canceledReason
        }
    }
    
    func delete(byId id: String) {
        guard let object = realm.object(ofType: SessionObject.self, forPrimaryKey: id) else { return }

        try! realm.write {
            realm.delete(object)
        }
    }
    
    func deleteAll() {
        try! realm.write {
            let objects = realm.objects(SessionObject.self)
            
            objects.forEach({
                realm.delete($0)
            })
        }
    }
    
    func count(byMeditation meditation: Meditation) -> Int {
        let objects = realm.objects(SessionObject.self).filter { $0.meditationId == meditation.id }
        
        return  objects.count
    }

    func hasXSessions(days: Int) -> Bool {
        let objects = realm.objects(SessionObject.self)
        var ret = false
        var uniqueDays = Set<Int>()
        
        for object in objects {
            guard let dayOfYear = object.startDate.dayOfYear else { continue }
            
            print("DayOfYear: \(dayOfYear)")
            
            uniqueDays.insert(dayOfYear)
            
            print(uniqueDays.count)
            
            if uniqueDays.count >= days {
                ret = true
            }
        }

        return ret
    }
    
}
