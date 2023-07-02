//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

class Meditation: NSCopying, Equatable {
    let id: String
    var title: String
    var subtitle: String
    var sections: [MeditationSection]
    
    // @tested
    init(id: String = UUID().uuidString, title: String, subtitle: String, sections: [MeditationSection]) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.sections = sections
    }
    
    // @tested
    static func empty() -> Meditation {
        return Meditation(id: "", title: "", subtitle: "", sections: [])
    }
    
    func isNotEmpty() -> Bool {
        return id != ""
    }
    
    func copy(with zone: NSZone? = nil) -> Any {
        return Meditation(
            id: self.id,
            title: self.title,
            subtitle: self.subtitle,
            sections: self.sections
        )
    }
    
    var totalDuration: Int {
        var duration = 0
        
        sections.forEach { section in
            duration += section.duration
        }
        
        return duration
    }
    
    public static func == (lhs: MindfulMaker.Meditation, rhs: MindfulMaker.Meditation) -> Bool {
        lhs.id == rhs.id &&
        lhs.sections == rhs.sections &&
        lhs.title == rhs.title &&
        lhs.subtitle == rhs.subtitle &&
        lhs.totalDuration == rhs.totalDuration
    }
    
    func hasChanges(other: Meditation) -> Bool {
        if title != other.title { return true }
        if subtitle != other.subtitle { return true }

        for i in 0..<sections.count {
            if !sections[i].isEqual(other: other.sections[i]) {
                return true
            }
        }
        
        return false
    }
}
