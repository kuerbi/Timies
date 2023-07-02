//
//  MeditationSection+Fixtures.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 02.07.23.
//

@testable import MindfulMaker
import LoremSwiftum

//Extension of protocol 'MeditationSectionCommand' cannot have an inheritance clause
//extension MeditationSectionCommand: Equatable {
//
//}

extension MeditationSection: Equatable {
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
    
    public static func fixture() -> MeditationSection {
        return MeditationSection(
            type: .guide, // <- TODO: REPLACE WITH RANDOM TYPE
            duration: Int.random(in: 0...1000),
            source: .local, // <- TODO: REPLACE WITH RANDOM SOURCE
            path: Lorem.url
        )
    }
}

extension [MeditationSection] {
    static func fixture(numElements: Int) -> [MeditationSection] {
        var sections: [MeditationSection] = []
        
        for _ in 0...numElements {
            sections.append(MeditationSection.fixture())
        }
        
        return sections
    }
}
