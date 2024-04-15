//
//  NoteService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation

protocol NoteService {
    var notes: [Note] { get set }
    var session: MeditationSession? { get set }
    var meditation: Meditation? { get set }
    
    func loadNotes()
    func loadNotes(bySession session: MeditationSession)
    func loadNotes(byMeditationId meditationId: String)
    
    func updateAllNotes()
}
