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
    let mood: Int
    let endDate: Date
    let notes: [Note]
    let numPaused: Int
    let canceled: Bool
    let canceledReason: String?
    
    static func fromDomain(_ meditationSession: MeditationSession) -> MeditationSessionDTO {
        return MeditationSessionDTO(
            id: meditationSession.id,
            meditationId: meditationSession.id,
            name: meditationSession.name,
            startDate: meditationSession.startDate,
            duration: meditationSession.duration,
            mood: meditationSession.mood,
            endDate: meditationSession.endDate,
            notes: meditationSession.notes,
            numPaused: meditationSession.numPaused,
            canceled: meditationSession.canceled,
            canceledReason: meditationSession.canceledReason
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
            }),
            numPaused: meditationSession.numPaused,
            canceled: meditationSession.canceled,
            canceledReason: meditationSession.cancelReason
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
            notes: notes,
            numPaused: numPaused,
            canceled: canceled,
            canceledReason: canceledReason
        )
    }
}
