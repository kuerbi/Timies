//
//  MeditationSessionDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct MeditationSessionDTO {
    let id: String
    let meditation: MeditationDTO
    let startDate: Date
    let duration: Seconds
    let mood: Mood
    let endDate: Date
    
    static func fromDomain(_ meditationSession: MeditationSession) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditation: MeditationDTO.fromDomain(meditationSession.meditation),
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate
        )
    }
    
    static func fromObject(_ meditationSession: MeditationSessionObject) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditation: MeditationDTO.fromObject(meditationSession.meditation!),
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate
        )
    }
    
    func toDomain() -> MeditationSession {
        return MeditationSession(
            id: id,
            meditation: meditation.toDomain(),
            startDate: startDate,
            duration: duration,
            mood: mood,
            endDate: endDate
        )
    }
}
