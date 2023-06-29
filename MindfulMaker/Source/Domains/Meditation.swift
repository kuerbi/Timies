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
}
