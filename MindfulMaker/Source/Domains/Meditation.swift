//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

final class Meditation: NSCopying, Equatable {    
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
        return Meditation(id: "oVCWCaCGhK1geYgFu2CQJPuv82fmht", title: "", subtitle: "", sections: [])
    }
    
    var hasUserTitle: Bool {
        !title.isEmpty
    }
    
    var hasUserSubtitle: Bool {
        !subtitle.isEmpty
    }
    
    // @tested
    func isNotEmpty() -> Bool {
        return id != "oVCWCaCGhK1geYgFu2CQJPuv82fmht"
    }
    
    // @tested
    func copy(with zone: NSZone? = nil) -> Any {
        return Meditation(
            id: self.id,
            title: self.title,
            subtitle: self.subtitle,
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
        lhs.sections == rhs.sections &&
        lhs.title == rhs.title &&
        lhs.subtitle == rhs.subtitle &&
        lhs.totalDuration == rhs.totalDuration
    }
}
