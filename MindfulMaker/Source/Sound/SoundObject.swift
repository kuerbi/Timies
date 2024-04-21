//
//  SoundObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation
import RealmSwift

final class SoundObject: Object {
    @objc dynamic var id: String = UUID().uuidString
    @objc dynamic var displayName: String = ""
    @objc dynamic var filepath: String = ""
    @objc dynamic var author: String = ""
    @objc dynamic var source: String = ""
    @objc dynamic var licence: String = ""
    @objc dynamic var type: String = ""

    override static func primaryKey() -> String? {
        return "id"
    }
}
