//
//  MeditationRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift

protocol MeditationRepository: AnyObject {
    func create(meditation: Meditation?)
    func getMeditations(isArchived: Bool) -> [Meditation]
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection]
    func update(meditation: Meditation?)
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection)
    func deleteAll()
    func archive(meditation: Meditation, _ yes: Bool)
    func delete(meditation: Meditation)
    func reorder(from: Int, to: Int)
}

class MeditationRepositoryImpl: RealmRepository, MeditationRepository {
    func reorder(from sourceIndex: Int, to destinationIndex: Int) {
        let objects = realm.objects(MeditationObject.self).sorted { $0.position < $1.position }
        
        // Stelle sicher, dass die Indizes innerhalb des gültigen Bereichs liegen
        guard sourceIndex < objects.count, destinationIndex < objects.count else {
            return
        }
        
        try! realm.write {
             let sourceObject = objects[sourceIndex]
             let destinationObject = objects[destinationIndex]

             let destinationObjectOrder = destinationObject.position

             if sourceIndex < destinationIndex {
                 for index in sourceIndex...destinationIndex {
                     let object = objects[index]
                     object.position -= 1
                 }
             } else {
                 for index in (destinationIndex..<sourceIndex) {
                     let object = objects[index]
                     object.position += 1
                 }
             }
        
             sourceObject.position = destinationObjectOrder
        }
    }
    
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection] {
        var meditationSections: [MeditationSection] = []
        
        let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id)
    
        object?.sectionObjects.forEach({ section in
            meditationSections.append(MeditationSectionDTO.fromObject(section).toDomain())
        })
        
        return meditationSections
    }
    
    func getMeditations(isArchived: Bool = false) -> [Meditation] {
        let results: Results<MeditationObject> = realm.objects(MeditationObject.self).where { query in
            query.isArchived == isArchived
        }.sorted(byKeyPath: "position")
        
        var meditations: [Meditation] = []
                    
        results.forEach { meditationObject in
            meditations.append(MeditationDTO.fromObject(meditationObject).toDomain())
        }

        return meditations
    }
    
    // replaces the sections in a meditation
    func update(meditation: Meditation?) {
        guard let meditation = meditation else { return }
        
        if let object = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id) {
        do {
            try realm.write {
                object.sectionObjects.removeAll()
                
                object.title = meditation.title
                
                if let reason = meditation.reason {
                    object.reason = realm.object(ofType: ReasonObject.self, forPrimaryKey: reason.id)
                } else {
                    let objectReason = ReasonObject()
                    objectReason.id = "no-reason"
                    objectReason.title = "No Reason"
                    
                    if let o = realm.object(ofType: ReasonObject.self, forPrimaryKey: "no-reason") {
                        object.reason = o
                    } else {
                        object.reason = objectReason
                    }
                }
                
                meditation.sections.forEach { section in
                    let meditationSectionObject = SectionObject()
        
                    meditationSectionObject.type = section.type
                    meditationSectionObject.path = section.path
                    meditationSectionObject.source = section.source
                    meditationSectionObject.duration = section.duration
                    
                    object.sectionObjects.append(meditationSectionObject)
                }
            }
        } catch {
                
            }
        }
    }
    
    func create(meditation: Meditation?) {
        guard let meditation = meditation else { return }
        
        do {
            try realm.write {
                let object = MeditationObject()
                
                if let lastPosition = realm.objects(MeditationObject.self).sorted(byKeyPath: "position").last?.position {
                    object.position = lastPosition + 1
                }
                
                object.title = meditation.title
                
                if let reason = meditation.reason {
                    object.reason = realm.object(ofType: ReasonObject.self, forPrimaryKey: reason.id)
                } else {
                    let objectReason = ReasonObject()
                    objectReason.id = "no-reason"
                    objectReason.title = "No Reason"
                    
                    if let o = realm.object(ofType: ReasonObject.self, forPrimaryKey: "no-reason") {
                        object.reason = o
                    } else {
                        object.reason = objectReason
                    }
                }

                for section in meditation.sections {
                    let sectionObject = SectionObject()
                    
                    sectionObject.duration = section.duration
                    sectionObject.path = section.path
                    sectionObject.type = section.type
        
                    object.sectionObjects.append(sectionObject)
                }
                
                realm.add(object)
            }
        } catch {
            
        }
    }
    
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection) {
        do {
            try! realm.write {
                if let sectionObject = realm.object(ofType: SectionObject.self, forPrimaryKey: section.id) {
                    realm.delete(sectionObject)
                } else {
                   // print("Ups i have nothing deleted")
                }
                        
                meditation.sections.removeAll { s in
                    return s.id == section.id
                }
            }
        }
    }
    
    func deleteAll() {
        do {
            try! realm.write {
                let objects = realm.objects(MeditationObject.self)
                realm.delete(objects)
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
            }
        }
    }
}
