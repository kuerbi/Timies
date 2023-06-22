//
//  MeditationSectionDTO.swift
//  MeditationApp
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import RealmSwift

@objc enum SectionType: Int, RealmEnum {
  case duration
  case sound
  case music
}

@objc enum Source: Int, RealmEnum {
    // use the Assets/Sounds folder as the source
    case local
    
    // use a server source
    case server
}

class MeditationSectionObject : Object {
    // Section Type can be a duration or a sound or backgroudn music
    @objc dynamic var type = SectionType.duration
    
    // The duration in seconds
    @objc dynamic var duration = 0.0
    
    // if type is sound. the data is the path to the sound if type is duration then soundPath is an empty string
    @objc dynamic var soundPath = ""
    
    // The source of of the soundPath
    @objc dynamic var source = Source.local
    
    var parentMeditation = LinkingObjects(fromType: MeditationObject.self, property: "meditationObjects")
}
