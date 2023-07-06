//
//  MeditationRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

final class MeditationRepositoryImpl: RealmRepository, MeditationRepository {
    // if dirty is true we have new data
    private var _isDirty = true
    var cachedMeditations: [Meditation] = []
    var cachedArchiveMeditations: [Meditation] = []
    
    public var isDirty: Bool {
        get {
            _isDirty
        }
    }
    
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection] {
        // This implementation is not really necessary now because there is already every section in meditation object
        
        var meditationSections: [MeditationSection] = []
        
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)
    
        object?.sectionObjects.forEach({ section in
            meditationSections.append(MeditationSectionDTO.fromObject(section).toDomain())
        })
        
        _isDirty = false
        
        return meditationSections
    }
    
    // TODO: Improve performence! This is not good. We load everything means not only the meditation but also every section in it. But that's okay for first because the app still loads fast even with 1000 Session where each session has 47 Sections. Even intense user would have maybe 50 Sessions? So I ignore this for now. I know a lot of code is not necessary and could be updated like getAllSectionsFrom becuase we have already the sections in meditation Object. but i leave it for now
    func getMeditations(isArchived: Bool = false) -> [Meditation] {
        // TODO: It would be better when the archived meditation use caching too
        if _isDirty || isArchived {
            let results: Results<MeditationObject> = realm.objects(MeditationObject.self).where { query in
                query.isArchived == isArchived
            }
            
            cachedMeditations = []
            
            results.forEach { meditationObject in
                cachedMeditations.append(MeditationDTO.fromObject(meditationObject).toDomain())
            }
            print("Got meditations from realm")
        } else {
            print("Got meditations from cache")
        }
        
        // TODO: Improve this
        if !isArchived {
            _isDirty = false
        }
        
        return cachedMeditations
    }
    
    // replaces the sections in a meditation
    func update(meditation: Meditation) {
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)
            
        if let object = object {
            do {
                try realm.write {
                    object.sectionObjects.removeAll()
                    
                    object.title = meditation.title
                    object.subtitle = meditation.subtitle
                    
                    meditation.sections.forEach { section in
                        let meditationSectionObject = MeditationSectionObject()
            
                        meditationSectionObject.type = section.type
                        meditationSectionObject.path = section.path
                        meditationSectionObject.source = section.source
                        meditationSectionObject.duration = section.duration
                        
                        object.sectionObjects.append(meditationSectionObject)
                    }
                    
                    _isDirty = true
                }
            } catch {
                
            }
        }
    }
    
    func create(meditation: Meditation) {
        do {
            try realm.write {
                let object = MeditationObject()
                object.id = meditation.id
                object.title = meditation.title
                object.subtitle = meditation.subtitle
                
                for section in meditation.sections {
                    let sectionObject = MeditationSectionObject()
                    
                    sectionObject.duration = section.duration
                    sectionObject.path = section.path
                    sectionObject.type = section.type
        
                    object.sectionObjects.append(sectionObject)
                }
                
                realm.add(object)
                _isDirty = true
            }
        } catch {
            
        }
    }
    
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection) {
        do {
            try! realm.write {
                if let sectionObject = realm.object(ofType: MeditationSectionObject.self, forPrimaryKey: section.id) {
                    realm.delete(sectionObject)
                } else {
                    print("Ups i have nothing deleted")
                }
          
                meditation.sections.removeAll { s in
                    return s.id == section.id
                }
                
                _isDirty = true
            }
        }
    }
    
    func deleteAll() {
        do {
            try! realm.write {
                let objects = realm.objects(MeditationObject.self)
                realm.delete(objects)
                _isDirty = true
            }
        }
    }
    
    func archive(meditation: Meditation, _ yes: Bool = true) {
        do {
            guard let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id) else {
                return
            }
            
            try! realm.write {
                object.isArchived = yes
                _isDirty = true
            }
            
        }
    }
    
    func delete(meditation: Meditation) {
        do {
            guard let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id) else {
                return
            }
            
            try! realm.write {
                realm.delete(object)
                _isDirty = true
            }
        }
    }
}
