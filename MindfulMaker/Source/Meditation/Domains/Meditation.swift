//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

class Meditation: Equatable {
    let id: String
    var title: String
    var reason: MeditationReason?
    var sections: [MeditationSection]
    
    // @tested
    init(id: String = UUID().uuidString, 
         title: String = "",
         reason: MeditationReason?,
         sections: [MeditationSection] = []) {
        self.id = id
        self.title = title
        self.reason = reason
        self.sections = sections
    }
    
    // @tested
    static func empty() -> Meditation {
        return Meditation(id: "", title: "", reason: nil, sections: [])
    }
    
    // @tested
    func isNotEmpty() -> Bool {
        return id != ""
    }
    
    // @tested
    func copy() -> Meditation {
        return Meditation(
            id: self.id,
            title: self.title,
            reason: self.reason,
            sections: self.sections
        )
    }
    
    // @tested
    var totalDuration: Int {
        var duration = 0
        
        sections.forEach { section in
            duration += section.duration
        }
        
        return duration
    }
    
    // @tested
    public static func == (lhs: MindfulMaker.Meditation, rhs: MindfulMaker.Meditation) -> Bool {
        lhs.id == rhs.id &&
        lhs.title == rhs.title &&
        lhs.reason == rhs.reason &&
        lhs.sections == rhs.sections &&
        lhs.totalDuration == rhs.totalDuration
    }
}
