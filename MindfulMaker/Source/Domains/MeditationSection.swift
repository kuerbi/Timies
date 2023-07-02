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
    let path: String
    
    var command: MeditationSectionCommand!
    
    static func empty() -> MeditationSection {
        return self.init(type: .timer, duration: 0, source: .local, path: "")
    }
    
    static func pause(duration: Int) -> MeditationSection {
        return MeditationSection(type: .pause, duration: duration, source: .local, path: "")
    }
    
    static func timer(duration: Int) -> MeditationSection {
        return MeditationSection(type: .timer, duration: duration, source: .local, path: "")
    }
    
    static func music(path: String, source: Source, duration: Int = 0) -> MeditationSection {
        return MeditationSection(type: .music, duration: duration, source: source, path: path)
    }
    
    static func sound(path: String, source: Source, duration: Int = 0) -> MeditationSection {
        return MeditationSection(type: .sound, duration: duration, source: source, path: path)
    }
    
    public static func == (lhs: MindfulMaker.MeditationSection, rhs: MindfulMaker.MeditationSection) -> Bool {
        return (
            lhs.id == rhs.id &&
            lhs.title == rhs.title &&
            lhs.duration == rhs.duration &&
            lhs.instruction == lhs.instruction &&
            lhs.path == rhs.path &&
            lhs.type == rhs.type
            //lhs.command == rhs.command
        )
    }
    
    // TODO: Remove becuase we have ==
    func isEqual(other: MeditationSection) -> Bool {
        return (
            id == other.id &&
            type == other.type &&
            duration == other.duration &&
            source == other.source &&
            path == other.path
        )
    }
    
    init(type: SectionType, duration: Seconds, source: Source, path: String) {
        self.init(id: UUID().uuidString, type: type, duration: duration, source: source, path: path)
    }

    init(id: String = UUID().uuidString, type: SectionType, duration: Seconds, source: Source, path: String) {
        self.id = id
        self.type = type
        self.duration = duration
        self.source = source
        self.path = path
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
                return path
            case .music:
                return path
            case .picture:
                return path
            case .affirmation:
                return path
            case .guide:
                return Utils.toMinuteOrSecondsString(duration)
        }
    }
    
    var title: String {
        switch type {
            case .pause:
                return "Start Pause"
            case .timer:
                return "Start Timer"
            case .sound:
                return "Play Sound"
            case .music:
                return "Play Music"
            case .picture:
                return "Show Picture"
            case .affirmation:
                return "Play Affirmation"
            case .guide:
                return "Play Guide"
        }
    }
    
    var instruction: String {
        switch type {
            case .pause:
                return "Pause"
            case .timer:
                return "Timer"
            case .sound:
                return "Sound plays"
            case .music:
                return "Music plays"
            case .picture:
                return "Picture"
            case .affirmation:
                return "Affirmation"
            case .guide:
                return "Guide"
        }
    }
}
