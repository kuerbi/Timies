//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

enum MeditationType {
    case prepare
    case normal
}

struct MeditationSection {
    typealias Seconds = Int
    
    let name: String
    let duration: Seconds
    let soundUrl: URL?
    let type: MeditationType
    
    init(name: String, duration: Seconds, soundUrl: URL? = nil, type: MeditationType = .normal) {
        self.name = name
        self.duration = duration
        self.soundUrl = soundUrl
        self.type = type
    }
}
