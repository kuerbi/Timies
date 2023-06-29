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
    let path: String?
    let source: Source
    
    static func fromDomain(_ meditationSection: MeditationSection) -> MeditationSectionDTO {
        return MeditationSectionDTO(
            id: meditationSection.id,
            type: meditationSection.type,
            duration: meditationSection.duration,
            path: meditationSection.path,
            source: meditationSection.source
        )
    }
    
    static func fromObject(_ meditationSectionObject: MeditationSectionObject) -> MeditationSectionDTO {
        return MeditationSectionDTO(
            id: meditationSectionObject.id,
            type: meditationSectionObject.type,
            duration: meditationSectionObject.duration,
            path: meditationSectionObject.path,
            source: meditationSectionObject.source
        )
    }
    
    func toDomain() -> MeditationSection {
        return MeditationSection(
            type: type,
            duration: duration,
            source: source,
            path: path
        )
    }
}
