//
//  MeditationReasonObject.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 02.07.23.
//

import RealmSwift
import Foundation

final class ReasonObject: Object {
    @objc dynamic var id: String = "0-en"
    @objc dynamic var lang: String = "en"
    @objc dynamic var title = ""
    @objc dynamic var descr = ""
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
