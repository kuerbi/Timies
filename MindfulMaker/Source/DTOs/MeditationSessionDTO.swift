//
//  MeditationSessionDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct MeditationSessionDTO {
    let id: String
    let meditationId: String
    let startDate: Date
    let duration: Seconds
    let mood: Mood
    let endDate: Date
    
    static func fromDomain(_ meditationSession: MeditationSession) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditationId: meditationSession.id,
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate
        )
    }
    
    static func fromObject(_ meditationSession: MeditationSessionObject) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditationId: meditationSession.id,
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate
        )
    }
    
    func toDomain() -> MeditationSession {
        return MeditationSession(
            id: id,
            meditationId: meditationId,
            startDate: startDate,
            duration: duration,
            mood: mood,
            endDate: endDate
        )
    }
}
