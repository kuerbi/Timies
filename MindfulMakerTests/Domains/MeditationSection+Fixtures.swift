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

extension MeditationSection {
    public static func fixture(
        duration: Int = Int.random(in: 0...1000)
    ) -> MeditationSection {
        return MeditationSection(
            type: .guide, // <- TODO: REPLACE WITH RANDOM TYPE
            duration: duration,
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
