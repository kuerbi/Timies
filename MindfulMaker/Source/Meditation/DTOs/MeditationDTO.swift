//
//  MeditationDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation
import RealmSwift

struct MeditationDTO {
    let id: String
    let title: String
    let subtitle: String
    let sectionsDTO: [MeditationSectionDTO]
    
    static func fromDomain(_ meditation: Meditation) -> MeditationDTO {
        return MeditationDTO(
            id: meditation.id,
            title: meditation.title,
            subtitle: meditation.subtitle,
            sectionsDTO: meditation.sections.map({ section in
                return MeditationSectionDTO.fromDomain(section)
            })
        )
    }
    
    static func fromObject(_ meditationObject: MeditationObject) -> MeditationDTO {
        return MeditationDTO(
            id: meditationObject.id,
            title: meditationObject.title,
            subtitle: meditationObject.subtitle,
            sectionsDTO: meditationObject.sectionObjects.map({ sectionObject in
                return MeditationSectionDTO.fromObject(sectionObject)
            })
        )
    }
    
    func toDomain() -> Meditation {
        return Meditation(
            id: id,
            title: title,
            subtitle: subtitle,
            sections: sectionsDTO.map({ sectionDTO in
                return sectionDTO.toDomain()
            })
        )
    }
}
