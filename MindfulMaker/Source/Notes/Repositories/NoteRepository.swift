//
//  NoteRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation

protocol NoteRepository: AnyObject {
    func loadNotes() -> [Note]
    func loadNotes(bySessionId sessionId: String) -> [Note]
    func loadNotes(byMeditationId meditationId: String) -> [Note]

    func saveNote(note: Note, session: SessionObject, meditationId: String)
    func updateNotes(notes: [Note], session: MeditationSession, meditation: Meditation)
    func countNotes(byMeditationId meditationId: String) -> Int
    func countNotes(bySessionId sessionId: String) -> Int
}

