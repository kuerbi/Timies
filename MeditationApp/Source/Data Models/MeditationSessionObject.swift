//
//  MeditationSessionObject.swift
//  MeditationApp
//
//  Created by Michael Golenia on 21.06.23.
//

import Foundation
import RealmSwift

final class MeditationSessionObject: Object {
    @objc dynamic var meditation: MeditationObject?
    @objc dynamic var mood: Int = 0
    @objc dynamic var totalDuration: Int = 0
    @objc dynamic var startDate: Date = Date()
    @objc dynamic var endDate: Date = Date()
}
