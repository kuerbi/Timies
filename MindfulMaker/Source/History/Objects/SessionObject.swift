//
//  MeditationSessionObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.06.23.
//

import Foundation
import RealmSwift

@objc enum Mood: Int, RealmEnum {
    case unknown = 0
    // OLD MOODS
    case okay = 1
    case good = 2
    case happy = 3
    case veryhappy = 4
    
    // NEW MOODS
    case calm
    case connected
    case energized
    case excited
    case fulfilled
    case grateful
    case newhappy
    case inspired
    case peaceful
    case reflective
    case relaxed
    case serene
}

final class SessionObject: Object {
    @objc dynamic var id: String = UUID().uuidString

    @objc dynamic var meditationId: String = ""
    @objc dynamic var name: String = ""
    @objc dynamic var mood: Mood = .unknown
    @objc dynamic var duration: Seconds = 0
    @objc dynamic var startDate: Date = Date()
    @objc dynamic var endDate: Date = Date()
    @objc dynamic var canceled: Bool = false
    @objc dynamic var cancelReason: String = ""
    
    var notes: List<NoteObject> = List<NoteObject>()
    
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
