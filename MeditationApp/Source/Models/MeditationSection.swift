//
//  MeditationSession.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

enum MeditationSectionType {
    case duration
    case sound
}

class MeditationSection {
    let title: String
    let instruction: String?
    let duration: Seconds
    let soundName: String?
    let type: MeditationSectionType
        
    init(title: String, instruction: String?, duration: Seconds = 0, soundName: String?, type: MeditationSectionType) {
        self.title = title
        self.instruction = instruction
        self.duration = duration
        self.soundName = soundName
        self.type = type
    }
    
    // Creates a Sound Section
    static func sound(_ soundName: String) -> MeditationSection {
        MeditationSection(title: "", instruction: "", soundName: soundName, type: .sound)
    }
    
    static func prepare(_ duration: Int) -> MeditationSection {
        return MeditationSection(title: "Warm Up", instruction: "Take a comfortable position", duration: duration, soundName: "prepare", type: .duration)
    }
    
    static func duration(_ duration: Int) -> MeditationSection {
        return MeditationSection(title: "Meditation", instruction: "", duration: duration, soundName: "", type: .duration)
    }
    
    static func final() -> MeditationSection {
        return MeditationSection(title: "Finish", instruction: "", soundName: nil, type: .duration)
    }
}
