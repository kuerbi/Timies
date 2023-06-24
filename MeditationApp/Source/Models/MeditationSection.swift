//
//  MeditationSection.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

class MeditationSection {
    let title: String
    let instruction: String?
    let duration: Seconds
    let soundName: String?
    let type: SectionType
        
    init(title: String, instruction: String?, duration: Seconds = 0, soundName: String?, type: SectionType) {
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
    
    static func music(_ soundName: String) -> MeditationSection {
        MeditationSection(title: "", instruction: "", soundName: soundName, type: .music)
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
    
    func getValue() -> String {
        switch type {
            case .duration:
                return "Meditation"
            case .sound:
                return soundName!
            case .music:
                return soundName!
        }
    }
}
