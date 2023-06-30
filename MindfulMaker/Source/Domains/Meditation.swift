//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

struct Meditation {
    let id: String
    let title: String
    let subtitle: String
    let sections: [MeditationSection]
    
    var totalDuration: Int {
        var duration = 0
        
        sections.forEach { section in
            duration += section.duration
        }
        
        return duration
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
