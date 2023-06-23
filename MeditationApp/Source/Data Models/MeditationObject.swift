//
//  MeditationData.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import RealmSwift
import Foundation

final class MeditationObject: Object {
    @objc dynamic var id: String = UUID().uuidString
    @objc dynamic var title = ""
    @objc dynamic var subtitle = ""
    
    func duration() -> Int {
        var duration = 0
        
        sectionObjects.forEach { section in
            duration += section.duration
        }
        
        return duration
    }
    
    let sectionObjects = List<MeditationSectionObject>()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
