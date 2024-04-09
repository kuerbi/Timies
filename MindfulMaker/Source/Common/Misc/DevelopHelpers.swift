//
//  AppDelegateDevelop.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import Foundation
import RealmSwift
import LoremSwiftum

final class DevelopHelpers {
    static let realm = try! Realm()
    static let meditationRepository = MeditationRepositoryImpl()
    static let soundRepository = AudioRepositoryImpl()

    
    static func resetRealm() {
        let defaultPath = Realm.Configuration.defaultConfiguration.fileURL?.path
        
        do {
            try FileManager.default.removeItem(atPath: defaultPath!)
        } catch {
            
        }
        
        try! realm.write {
            realm.deleteAll()
        }
    }
    
    static func createRandomSection() -> MeditationSection {
        let section = MeditationSection(
            type: .timer,
            duration: Int.random(in: 0...300),
            source: .local,
            ressource: ""
        )
        
        return section
    }
    
    static func createRandomSections() -> [MeditationSection] {
        var sections = [MeditationSection]()
        let num = Int.random(in: 20...30)
        
        for _ in 1...num {
            sections.append(createRandomSection())
        }
        
        return sections
    }
    
    static func createRandomMeditations(num: Int) {
        for _ in 1...num {
            let meditation = Meditation(
                title: Lorem.word,
                reason: MeditationReason(lang: "de", title: "Joo", description: "lkjdf"),
                sections: createRandomSections()
            )
            
            meditationRepository.create(meditation: meditation)
        }
    }
}
