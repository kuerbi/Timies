//
//  MeditationSectionDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct MeditationSectionDTO {
    let id: String
    let type: SectionType
    let duration: Seconds
    let ressource: String
    let source: Source
    
    static func fromDomain(_ meditationSection: MeditationSection) -> MeditationSectionDTO {
        return MeditationSectionDTO(
            id: meditationSection.id,
            type: meditationSection.type,
            duration: meditationSection.duration,
            ressource: meditationSection.ressource,
            source: meditationSection.source
        )
    }
    
    static func fromObject(_ meditationSectionObject: SectionObject) -> MeditationSectionDTO {
        return MeditationSectionDTO(
            id: meditationSectionObject.id,
            type: meditationSectionObject.type,
            duration: meditationSectionObject.duration,
            ressource: meditationSectionObject.ressource,
            source: meditationSectionObject.source
        )
    }
    
    func toDomain() -> MeditationSection {
        return MeditationSection(
            type: type,
            duration: duration,
            source: source,
            ressource: ressource
        )
    }
}
