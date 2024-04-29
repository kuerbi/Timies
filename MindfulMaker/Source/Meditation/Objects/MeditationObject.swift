//
//  MeditationData.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import RealmSwift
import Foundation

final class MeditationObject: Object {
    @objc dynamic var id: String = UUID().uuidString
    @objc dynamic var reason: ReasonObject?
    @objc dynamic var title = ""
    @objc dynamic var isArchived: Bool = false
    @objc dynamic var position: Int = 0
    
    var sectionObjects = List<SectionObject>()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
