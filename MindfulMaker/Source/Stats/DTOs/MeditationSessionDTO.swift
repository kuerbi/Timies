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
    let name: String
    let startDate: Date
    let duration: Seconds
    let mood: Mood
    let endDate: Date
    let notes: [Note]
    
    static func fromDomain(_ meditationSession: MeditationSession) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditationId: meditationSession.id,
            name: meditationSession.name,
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate,
            notes: meditationSession.notes
        )
    }
    
    static func fromObject(_ meditationSession: SessionObject) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditationId: meditationSession.id,
            name: meditationSession.name,
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate,
            notes: meditationSession.notes.map({ noteObject in
                Note(date: noteObject.date, text: noteObject.text)
            })
        )
    }
    
    func toDomain() -> MeditationSession {
        return MeditationSession(
            id: id,
            meditationId: meditationId,
            name: name,
            startDate: startDate,
            endDate: endDate,
            duration: duration,
            mood: mood,
            notes: notes
        )
    }
}
