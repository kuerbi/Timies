//
//  MeditationSessionObject.swift
//  MeditationApp
//
//  Created by Michael Golenia on 21.06.23.
//

import Foundation
import RealmSwift

@objc enum Moods: Int, RealmEnum {
  case unknown
  case okay
  case good
  case happy
  case veryhappy
}

final class MeditationSessionObject: Object {
    @objc dynamic var id: String = UUID().uuidString

    @objc dynamic var meditation: MeditationObject?
    @objc dynamic var mood: Moods = .okay
    @objc dynamic var totalDuration: Seconds = 0
    @objc dynamic var startDate: Date = Date()
    @objc dynamic var endDate: Date = Date()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
