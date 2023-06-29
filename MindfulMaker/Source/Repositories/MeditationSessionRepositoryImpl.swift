//
//  MeditationSessionRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

class MeditationSessionRepositoryImpl: RealmRepository, MeditationSessionRepository {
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
