//
//  MeditationSectionDTO.swift
//  MeditationApp
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import RealmSwift

class MeditationSectionDTO : Object {
    @objc dynamic var duration = 0.0
    var parentMeditation = LinkingObjects(fromType: MeditationDTO.self, property: "meditationSectionsDTO")
}
