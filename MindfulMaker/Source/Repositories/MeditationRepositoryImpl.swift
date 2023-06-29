//
//  MeditationRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

class MeditationRepositoryImpl: RealmRepository, MeditationRepository {
    func getAllSections(meditation: Meditation) -> [MeditationSection] {
        var meditationSections: [MeditationSection] = []
        
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)
    
        object?.sectionObjects.forEach({ section in
            meditationSections.append(MeditationSectionDTO.fromObject(section).toDomain())
        })
        
        return meditationSections
    }
    
    func getMeditations() -> [Meditation] {
        let results: Results<MeditationObject> = realm.objects(MeditationObject.self)
        
        var meditations: [Meditation] = []
   
        results.forEach { meditationObject in
            meditations.append(MeditationDTO.fromObject(meditationObject).toDomain())
        }
        
        return meditations
    }
}
