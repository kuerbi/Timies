//
//  Meditation+Fixtures.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 02.07.23.
//

@testable import MindfulMaker

extension Meditation {
    static func fixture(
        title: String = .fixture(),
        subtitle: String = .fixture(),
        sections: [MeditationSection] = .fixture(numElements: 10)
    ) -> Meditation {
        return .init(
            title: title,
            subtitle: subtitle,
            sections: sections
        )
    }
}
