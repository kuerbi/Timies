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
    let reason: MeditationReasonDTO?
    let reasonId: String?
    let sectionsDTO: [MeditationSectionDTO]
    
    static func fromDomain(_ meditation: Meditation) -> MeditationDTO {
        return MeditationDTO(
            id: meditation.id,
            title: meditation.title,
            reason: MeditationReasonDTO.fromDomain(meditation.reason!),
            reasonId: meditation.reason?.id,
            sectionsDTO: meditation.sections.map({ section in
                return MeditationSectionDTO.fromDomain(section)
            })
        )
    }
    
    static func fromObject(_ meditationObject: MeditationObject) -> MeditationDTO {
        return MeditationDTO(
            id: meditationObject.id,
            title: meditationObject.title,
            reason: MeditationReasonDTO.fromObject(meditationObject.reason),
            reasonId: meditationObject.reasonId,
            sectionsDTO: meditationObject.sectionObjects.map({ sectionObject in
                return MeditationSectionDTO.fromObject(sectionObject)
            })
        )
    }
    
    func toDomain() -> Meditation {
        return Meditation(
            id: id,
            title: title,
            reason: reason?.toDomain(),
            sections: sectionsDTO.map({ sectionDTO in
                return sectionDTO.toDomain()
            })
        )
    }
}
