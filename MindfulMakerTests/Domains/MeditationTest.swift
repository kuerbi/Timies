//
//  MeditationTest.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 02.07.23.
//

import XCTest
import LoremSwiftum
@testable import MindfulMaker

extension Meditation: Equatable {
    public static func == (lhs: MindfulMaker.Meditation, rhs: MindfulMaker.Meditation) -> Bool {
        lhs.id == rhs.id &&
        lhs.sections == rhs.sections &&
        lhs.title == rhs.title &&
        lhs.subtitle == rhs.subtitle &&
        lhs.totalDuration == rhs.totalDuration
    }
}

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
    
    func testMeditationEmptyShouldReturnCorrect() throws {
        let expect = Meditation(id: "0", title: "", subtitle: "", sections: [])
        
        XCTAssertEqual(expect, Meditation.empty())
    }
}
