//
//  NoteObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation

import RealmSwift
import Foundation

final class NoteObject: Object {
    @objc dynamic var id: String = UUID().uuidString
    @objc dynamic var date: Date?
    @objc dynamic var deleteDate: Date?
    @objc dynamic var meditation: MeditationObject?
    @objc dynamic var session: SessionObject?
    @objc dynamic var text = ""
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
