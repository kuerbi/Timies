//
//  MeditationTest.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 02.07.23.
//

import XCTest
import LoremSwiftum
@testable import MindfulMaker

final class MeditationTest: XCTestCase {
    func testMeditationShouldInitWithCorrectValues() throws {
        let id = Lorem.word
        let title = Lorem.title
        let subtitle = Lorem.title
        let sections = [MeditationSection].fixture(numElements: Int.random(in: 0...100))
        
        let meditation = Meditation(id: id, title: title, subtitle: subtitle, sections: sections)
        
        XCTAssertEqual(meditation.id, id)
        XCTAssertEqual(meditation.title, title)
        XCTAssertEqual(meditation.subtitle, subtitle)
        XCTAssertEqual(meditation.sections, sections)
    }
}
