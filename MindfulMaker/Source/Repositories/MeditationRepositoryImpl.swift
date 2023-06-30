//
//  MeditationRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

class MeditationRepositoryImpl: RealmRepository, MeditationRepository {
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection] {
        // This implementation is not really necessary now because there is already every section in meditation object
        
        var meditationSections: [MeditationSection] = []
        
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)
    
        object?.sectionObjects.forEach({ section in
            meditationSections.append(MeditationSectionDTO.fromObject(section).toDomain())
        })
        
        return meditationSections
    }
    
    // TODO: Improve performence! This is not good. We load everything means not only the meditation but also every section in it. But that's okay for first because the app still loads fast even with 1000 Session where each session has 47 Sections. Even intense user would have maybe 50 Sessions? So I ignore this for now. I know a lot of code is not necessary and could be updated like getAllSectionsFrom becuase we have already the sections in meditation Object. but i leave it for now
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

        print("lkajsdfasdf")
        print(sections.count)
        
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
