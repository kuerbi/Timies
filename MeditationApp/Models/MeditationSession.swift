//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

struct MeditationSession {
    typealias Seconds = Int
    
    let name: String
    let duration: Seconds
    let soundUrl: URL?
    
    init(name: String, duration: Seconds, soundUrl: URL? = nil) {
        self.name = name
        self.duration = duration
        self.soundUrl = soundUrl
    }
}
