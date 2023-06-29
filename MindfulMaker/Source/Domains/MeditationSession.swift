//
//  MeditationSession.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct MeditationSession {
    let id: String
    let meditation: Meditation
    let startDate: Date
    let duration: Seconds
    let mood: Mood
    let endDate: Date
    
    init(id: String = UUID().uuidString, meditation: Meditation, startDate: Date, duration: Seconds, mood: Mood, endDate: Date) {
        self.id = id
        self.meditation = meditation
        self.startDate = startDate
        self.duration = duration
        self.mood = mood
        self.endDate = endDate
    }
}
