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

class MeditationSectionObject : Object {
    @objc dynamic var id: String = UUID().uuidString

    // Section Type can be a duration or a sound or backgroudn music
    @objc dynamic var type = SectionType.timer
    
    // The duration in seconds
    @objc dynamic var duration = 0
    
    // if type is sound. the data is the path to the sound if type is duration then soundPath is an empty string
    @objc dynamic var soundPath = ""
    
    // The source of of the soundPath
    @objc dynamic var source = Source.local
    
    var parentMeditation = LinkingObjects(fromType: MeditationObject.self, property: "sectionObjects")
    
    override static func primaryKey() -> String? {
        return "id"
    }
    
    static func fromMeditationSection(_ meditationSection: MeditationSection) -> MeditationSectionObject {
        let meditationSectionObject = MeditationSectionObject()
        
        meditationSectionObject.type = meditationSection.type
        meditationSectionObject.duration = meditationSection.duration
        meditationSectionObject.soundPath = meditationSection.path ?? ""
        
        return meditationSectionObject
    }
    
    func toMeditationSection() -> MeditationSection {
        switch type {
            case .timer:
                return MeditationSection.duration(duration)

            case .sound:
                return MeditationSection.sound(soundPath)
            
            case .music:
                return MeditationSection.music(soundPath)
            
            case .picture:
                // TODO: Create MeditationSection.picture
                return MeditationSection.music(soundPath)
            
            case .affirmation:
                // TODO: Create MeditationSection.affirmation
                return MeditationSection.music(soundPath)
            
            case .guide:
            // TODO: Create MeditationSection.guide
                return MeditationSection.music(soundPath)
        }
    }
}
