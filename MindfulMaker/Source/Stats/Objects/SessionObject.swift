//
//  MeditationSessionObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.06.23.
//

import Foundation
import RealmSwift

@objc enum Mood: Int, RealmEnum {
  case unknown
  case okay
  case good
  case happy
  case veryhappy
}

final class SessionObject: Object {
    @objc dynamic var id: String = UUID().uuidString

    @objc dynamic var meditationId: String = ""
    @objc dynamic var name: String = ""
    @objc dynamic var mood: Mood = .unknown
    @objc dynamic var note: String = ""
    @objc dynamic var duration: Seconds = 0
    @objc dynamic var startDate: Date = Date()
    @objc dynamic var endDate: Date = Date()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
