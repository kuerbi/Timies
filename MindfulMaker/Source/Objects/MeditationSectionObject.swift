//
//  MeditationSectionDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import RealmSwift

@objc enum SectionType: Int, RealmEnum {
  case timer
  case pause
  case sound
  case music
  case picture
  case affirmation
  case guide
}

@objc enum Source: Int, RealmEnum {
    // use the Assets/Sounds folder as the source
    case local
    
    // use a server source
    case server
}

final class MeditationSectionObject : Object {
    @objc dynamic var id: String = UUID().uuidString

    // Section Type can be a duration or a sound or backgroudn music
    @objc dynamic var type = SectionType.timer
    
    // The duration in seconds
    @objc dynamic var duration = 0
    
    // the path to the resource. this can be a local asset or a url
    @objc dynamic var path = ""
    
    // The source of of the soundPath
    @objc dynamic var source = Source.local
    
    var parentMeditation = LinkingObjects(fromType: MeditationObject.self, property: "sectionObjects")
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
