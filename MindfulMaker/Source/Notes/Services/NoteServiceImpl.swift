//
//  NoteServiceImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation

class NoteServiceImpl: NoteService  {
    var session: MeditationSession?
    var meditation: Meditation?
    
    var notes: [Note]
    let repository: NoteRepository
        
    init(repository: NoteRepository) {
        self.repository = repository
        
        notes = []
    }
    
    func loadNotes() {
        notes = repository.loadNotes()
    }
    
    func loadNotes(bySession session: MeditationSession) {
        notes = repository.loadNotes(bySessionId: session.id)
    }
    
    func loadNotes(byMeditationId meditationId: String) {
        notes = repository.loadNotes(byMeditationId: meditationId)
    }
    
    func updateAllNotes() {
        guard let session = self.session else { return }
        guard let meditation = self.meditation else { return }

        repository.updateNotes(notes: self.notes, session: session, meditation: meditation)
    }
}

