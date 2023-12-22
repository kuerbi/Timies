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
#if DEBUG
    static let realm = try! Realm()
    static let meditationRepository = MeditationRepositoryImpl()
    static let soundRepository = SoundRepositoryImpl()
#endif
    
    static func resetRealm() {
#if DEBUG
        let defaultPath = Realm.Configuration.defaultConfiguration.fileURL?.path
        
        do {
            try FileManager.default.removeItem(atPath: defaultPath!)
        } catch {
            
        }
        
        try! realm.write {
            realm.deleteAll()
        }
#endif
    }
    
    static func createRandomSection() -> MeditationSection {
        let section = MeditationSection(
            type: .timer,
            duration: Int.random(in: 0...300),
            source: .local,
            path: ""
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
