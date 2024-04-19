//
//  MeditationSection.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

struct MeditationSection: Equatable {
    let id: String
    let type: SectionType
    let duration: Seconds
    let source: Source
    let ressource: String
    
    var command: MeditationSectionCommand!
    
    static func empty() -> MeditationSection {
        return self.init(type: .timer, duration: 0, source: .local, ressource: "")
    }
        
    func audioPlayerType() -> AudioPlayerType {
        switch type {
            case .timer:
                return AudioPlayerType.none
            case .pause:
                return AudioPlayerType.none
            case .sound:
                return AudioPlayerType.sound
            case .music:
                return AudioPlayerType.music
            case .picture:
                return AudioPlayerType.none
            case .affirmation:
                return AudioPlayerType.affirmation
            case .guide:
                return AudioPlayerType.guide
        }
    }
    
    func isAudio() -> Bool {
        return type == .affirmation || type == .music || type == .sound
    }
    
    func isEmpty() -> Bool {
        return (
            type == .timer &&
            duration == 0 &&
            source == .local &&
            ressource == ""
        )
    }
    
    static func pause(duration: Int) -> MeditationSection {
        return MeditationSection(type: .pause, duration: duration, source: .local, ressource: "")
    }
    
    static func timer(duration: Int) -> MeditationSection {
        return MeditationSection(type: .timer, duration: duration, source: .local, ressource: "")
    }
    
    static func music(ressource: String, source: Source, duration: Int = 0) -> MeditationSection {
        return MeditationSection(type: .music, duration: duration, source: source, ressource: ressource)
    }
    
    static func sound(ressource: String, source: Source, duration: Int = 0) -> MeditationSection {
        return MeditationSection(type: .sound, duration: duration, source: source, ressource: ressource)
    }
    
    public static func == (lhs: MindfulMaker.MeditationSection, rhs: MindfulMaker.MeditationSection) -> Bool {
        return (
            lhs.id == rhs.id &&
            lhs.title == rhs.title &&
            lhs.duration == rhs.duration &&
            lhs.instruction == lhs.instruction &&
            lhs.ressource == rhs.ressource &&
            lhs.type == rhs.type
            //lhs.command == rhs.command
        )
    }
    
    init(type: SectionType, duration: Seconds, source: Source, ressource: String) {
        self.init(id: UUID().uuidString, type: type, duration: duration, source: source, ressource: ressource)
    }

    init(id: String = UUID().uuidString, type: SectionType, duration: Seconds, source: Source, ressource: String) {
        self.id = id
        self.type = type
        self.duration = duration
        self.source = source
        self.ressource = ressource
        self.command = nil
        
        switch type {
            case .pause:
                command = MeditationSectionCommandPause(section: self)
            case .timer:
                command = MeditationSectionCommandTimer(section: self)
            case .sound:
                command = MeditationSectionCommandSound(section: self)
            case .music:
                command = MeditationSectionCommandMusic(section: self)
            default:
                // TODO: Replace With Empty Command
                command = MeditationSectionCommandTimer(section: self)
        }
    }
    
    var value: String {
        switch type {
            case .pause:
                return Utils.toMinuteOrSecondsString(duration)
            case .timer:
                return Utils.toMinuteOrSecondsString(duration)
            case .sound:
                return ressource
            case .music:
                return ressource
            case .picture:
                return ressource
            case .affirmation:
                return ressource
            case .guide:
                return Utils.toMinuteOrSecondsString(duration)
        }
    }
    
    var title: String {
        switch type {
            case .pause:
                return "Start Pause:".localized()
            case .timer:
                return "Start Timer:".localized()
            case .sound:
                return "Play Sound:".localized()
            case .music:
                return "Play Music:".localized()
            case .picture:
                return "Show Picture:".localized()
            case .affirmation:
                return "Play Affirmation:".localized()
            case .guide:
                return "Play Guide:".localized()
        }
    }
    
    var instruction: String {
        switch type {
            case .pause:
                return "Pause".localized()
            case .timer:
                return "Timer".localized()
            case .sound:
                return "Sound plays".localized()
            case .music:
                return "Music plays".localized()
            case .picture:
                return "Picture".localized()
            case .affirmation:
                return "Affirmation".localized()
            case .guide:
                return "Guide".localized()
        }
    }
}
