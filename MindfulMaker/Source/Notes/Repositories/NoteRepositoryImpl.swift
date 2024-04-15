//
//  NoteRepositoryImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation
import RealmSwift

class NoteRepositoryImpl: NoteRepository {
    let realmRepository: RealmRepository
    var realm: Realm!
    
    init(realmRepository: RealmRepository) {
        self.realmRepository = realmRepository
        realm = realmRepository.realm
    }
    
    func saveNote(note: Note, session: SessionObject, meditationId: String) {
        guard let meditation = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditationId) else { return }
                
        let noteObject = note.toObject()!
        noteObject.session = session
        noteObject.meditation = meditation
        
        try! realm.write {
            realm.add(noteObject, update: .modified)
            
            session.notes.append(noteObject)
        }
    }
    
    func loadNotes() -> [Note] {
        fatalError("Not implemented")
    }
    
    func loadNotes(byMeditationId meditationId: String) -> [Note] {
        var notes: [Note] = []
                
        if let meditationObject = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditationId) {
            let noteObjects = realm.objects(NoteObject.self).filter { noteObject in
                noteObject.meditation == meditationObject && noteObject.deleteDate == nil
            }
            
            notes = noteObjects.map { noteObject in Note(id: noteObject.id, date: noteObject.date, text: noteObject.text) }
                        
            return notes
        }
        
        return []
    }
    
    func loadNotes(bySessionId sessionId: String) -> [Note] {
        var notes: [Note] = []
                
        if let sessionObject = realm.object(ofType: SessionObject.self, forPrimaryKey: sessionId) {
            let noteObjects = realm.objects(NoteObject.self).filter { noteObject in
                noteObject.session == sessionObject && noteObject.deleteDate == nil
            }
            
            notes = noteObjects.map { noteObject in Note(id: noteObject.id, date: noteObject.date, text: noteObject.text) }
            
            return notes
        }
        
        return []
    }
    
    
    
    func updateNotes(notes: [Note], session: MeditationSession, meditation: Meditation) {
        guard let meditation = realm.object(ofType: MeditationObject.self, forPrimaryKey: meditation.id) else { return }
        
        let sessionObject = realm.object(ofType: SessionObject.self, forPrimaryKey: session.id)
        
        try! realm.write {
            notes.forEach { note in
                
                // Prüfen ob die Note leer ist
                if note.isEmpty() {
                    // Gibt es die Note?

                    if let noteObject = realm.object(ofType: NoteObject.self, forPrimaryKey: note.id) {
                        // Note löschen
                        noteObject.deleteDate = Date()
                    }
                } else {
                    let noteObject = note.toObject()!

                    noteObject.session = sessionObject
                    noteObject.meditation = meditation
              
                    realm.add(noteObject, update: .all)
                }
           
            }
        }
    }
    
    func countNotes(byMeditationId meditationId: String) -> Int {
        let objects = realm.objects(NoteObject.self).where {
            ($0.meditation.id == meditationId) && ($0.deleteDate == nil)
        }
        
        return objects.count
    }
    
    func countNotes(bySessionId sessionId: String) -> Int {
        let objects = realm.objects(NoteObject.self).where {
            ($0.session.id == sessionId) && ($0.deleteDate == nil)
        }
        
        return objects.count
    }
    
}
