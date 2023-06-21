//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

enum MeditationSectionType {
    case prepare
    case normal
}

protocol MeditationSection2 {
    func execute()
}

struct MeditationPrepareSection: MeditationSection2 {
    func execute() {
        print("Execute Prepare")
    }
}

class MeditationSection {
    typealias Seconds = Int
    
    let name: String
    let duration: Seconds
    let soundUrl: URL?
    let type: MeditationSectionType
    
    private var hasExecuted = false
    
    init(name: String, duration: Seconds, soundUrl: URL? = nil, type: MeditationSectionType = .normal) {
        self.name = name
        self.duration = duration
        self.soundUrl = soundUrl
        self.type = type
    }
    
    func executeOnce() {
        if !hasExecuted {
            print("Execute section \(name)")
            hasExecuted = true
        }
    }
}
