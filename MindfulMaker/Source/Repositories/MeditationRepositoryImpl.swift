//
//  MeditationRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

class MeditationRepositoryImpl: RealmRepository, MeditationRepository {
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection] {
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
    
    // replaces the sections in a meditation
    func replaceSections(meditation: Meditation, sections: [MeditationSection]) {
     
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)

        do {
            try realm.write {
                object?.sectionObjects.removeAll()
                
                sections.forEach { section in
                    let meditationSectionObject = MeditationSectionObject()
        
                    meditationSectionObject.type = section.type
                    meditationSectionObject.path = section.path
                    meditationSectionObject.source = section.source
                    meditationSectionObject.duration = section.duration
                    
                    object?.sectionObjects.append(meditationSectionObject)
                }
                
            }
        } catch {
            
        }
    }

}
