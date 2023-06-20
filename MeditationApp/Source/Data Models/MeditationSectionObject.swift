//
//  MeditationSectionDTO.swift
//  MeditationApp
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import RealmSwift

enum SectionType: String {
  case prepare
  case sound
  case duration
  case music
}

class MeditationSectionObject : Object {
    @objc dynamic var duration = 0.0
    @objc dynamic var type = K.SectionTypes.duration
    
    // if type is sound. the data is the path to the sound if type is duration then data is an empty string
    @objc dynamic var data = ""
    
    var parentMeditation = LinkingObjects(fromType: MeditationObject.self, property: "meditationSectionsDTO")
}
