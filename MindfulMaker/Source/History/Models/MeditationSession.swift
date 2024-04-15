//
//  MeditationSession.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation
import RealmSwift

struct MeditationSession {
    let id: String
    let meditationId: String
    let name: String
    let startDate: Date
    var duration: Seconds
    var endDate: Date
    var mood: Mood
    var notes: [Note]
    
    init(id: String = UUID().uuidString, meditationId: String, name: String, startDate: Date, endDate: Date, duration: Seconds, mood: Mood, notes: [Note]) {
        self.id = id
        self.meditationId = meditationId
        self.name = name
        self.startDate = startDate
        self.duration = duration
        self.mood = mood
        self.endDate = endDate
        self.notes = notes
    }
    
    func toObject() -> SessionObject {
        let object = SessionObject()
        
        object.id = id
        object.meditationId = meditationId
        object.duration = duration
        object.mood = mood
        object.name = name
        object.startDate = startDate
        object.endDate = endDate
        
       // object.notes = notes.map({ note in note.toObject() }))
        
        return object
    }
}
