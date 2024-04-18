//
//  MeditationSessionObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.06.23.
//

import Foundation
import RealmSwift

final class SessionObject: Object {
    @objc dynamic var id: String = UUID().uuidString

    @objc dynamic var meditationId: String = ""
    @objc dynamic var name: String = ""
    @objc dynamic var mood: Int = 0
    @objc dynamic var duration: Seconds = 0
    @objc dynamic var startDate: Date = Date()
    @objc dynamic var endDate: Date = Date()
    @objc dynamic var canceled: Bool = false
    @objc dynamic var cancelReason: String? = nil
    @objc dynamic var numPaused: Int = 0
    
    var notes: List<NoteObject> = List<NoteObject>()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
