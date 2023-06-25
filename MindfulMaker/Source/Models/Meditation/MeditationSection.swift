//
//  MeditationSection.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

class MeditationSection {
    let duration: Seconds
    let path: String?
    let type: SectionType
        
    init(duration: Seconds = 0, soundName: String?, type: SectionType) {
        self.duration = duration
        self.path = soundName
        self.type = type
    }
    
    // Creates a Sound Section
    static func sound(_ soundName: String) -> MeditationSection {
        MeditationSection(soundName: soundName, type: .sound)
    }
    
    static func music(_ soundName: String) -> MeditationSection {
        MeditationSection(soundName: soundName, type: .music)
    }
    
    static func prepare(_ duration: Int) -> MeditationSection {
        return MeditationSection(duration: duration, soundName: "prepare", type: .timer)
    }
    
    static func duration(_ duration: Int) -> MeditationSection {
        return MeditationSection(duration: duration, soundName: "", type: .timer)
    }
    
    static func final() -> MeditationSection {
        return MeditationSection(soundName: nil, type: .timer)
    }
    
    func getName() -> String {
        switch type {
            case .timer:
                return "Meditate for"
            case .sound:
                return "Play Sound"
            case .music:
                return "Play Music"
            case .picture:
                return "Show Picture"
            case .affirmation:
                return "Affirmation"
            case .guide:
                return "Guided"
        }
    }
    
    func getValue() -> String {
        switch type {
            case .timer:
                return Utils.toMinuteOrSecondsString(duration)
            case .sound:
                return path!
            case .music:
                return path!
            case .picture:
                return path!
            case .affirmation:
                return path!
            case .guide:
                return path!
        }
    }
}
