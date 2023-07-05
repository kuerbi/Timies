//
//  MeditationSession.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct MeditationSession {
    let id: String
    let meditationId: String
    let startDate: Date
    let duration: Seconds
    let mood: Mood
    let endDate: Date
    
    init(id: String = UUID().uuidString, meditationId: String, startDate: Date, duration: Seconds, mood: Mood, endDate: Date) {
        self.id = id
        self.meditationId = meditationId
        self.startDate = startDate
        self.duration = duration
        self.mood = mood
        self.endDate = endDate
    }
}
