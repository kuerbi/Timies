//
//  MeditationSection.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

class MeditationSection {
    let duration: Seconds
    let soundName: String?
    let type: SectionType
        
    init(duration: Seconds = 0, soundName: String?, type: SectionType) {
        self.duration = duration
        self.soundName = soundName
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
        return MeditationSection(duration: duration, soundName: "prepare", type: .duration)
    }
    
    static func duration(_ duration: Int) -> MeditationSection {
        return MeditationSection(duration: duration, soundName: "", type: .duration)
    }
    
    static func final() -> MeditationSection {
        return MeditationSection(soundName: nil, type: .duration)
    }
    
    func getName() -> String {
        switch type {
            case .duration:
                return "Meditate for"
            case .sound:
                return "Play Sound"
            case .music:
                return "Play Music"
        }
    }
    
    func getValue() -> String {
        switch type {
            case .duration:
                return Utils.toMinuteOrSecondsString(duration)
            case .sound:
                return soundName!
            case .music:
                return soundName!
        }
    }
}
