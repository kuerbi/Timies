////
////  MeditationTest.swift
////  MindfulMakerTests
////
////  Created by Michael Golenia on 02.07.23.
////
//
//import XCTest
//import LoremSwiftum
//@testable import MindfulMaker
//
//final class MeditationTest: XCTestCase {
//    func test_shouldInitWithCorrectValues() throws {
//        let id = Lorem.word
//        let title = Lorem.title
//        let subtitle = Lorem.title
//        let sections = [MeditationSection].fixture(numElements: Int.random(in: 0...100))
//        
//        let meditation = Meditation(id: id, title: title, subtitle: subtitle, sections: sections)
//        
//        XCTAssertEqual(meditation.id, id)
//        XCTAssertEqual(meditation.title, title)
//        XCTAssertEqual(meditation.subtitle, subtitle)
//        XCTAssertEqual(meditation.sections, sections)
//    }
//    
//    func test_emptyShouldReturnCorrect() throws {
//        let meditation = Meditation(id: "", title: "", subtitle: "", sections: [])
//        
//        XCTAssertEqual(meditation, Meditation.empty())
//    }
//    
//    func test_isNotEmpty() {
//        let expect = Meditation.empty()
//        let meditation = Meditation.fixture()
//        
//        XCTAssertFalse(expect.isNotEmpty(), "Meditation should have an empty id")
//    }
//    
//    func test_copy() {
//        let meditation1 = Meditation.fixture()
//        let meditation2 = meditation1.copy() as! Meditation
//        
//        XCTAssertEqual(meditation1, meditation2)
//    }
//    
//    func test_totalDuration_withEmptyArray() {
//        let sections: [MeditationSection] = []
//        
//        let meditation = Meditation.fixture(
//            sections: sections
//        )
//        
//        XCTAssertEqual(meditation.totalDuration, 0)
//    }
//    
//    func test_totalDuration_withArray() {
//        var arr: [Int] = []
//        let numElements = Int.random(in: 2...10)
//        
//        for _ in 1...numElements {
//            arr.append(Int.random(in: 1...100))
//        }
//        
//        let sections: [MeditationSection] = arr.map { i in
//            return MeditationSection.fixture(duration: i)
//        }
//        
//        let meditation = Meditation.fixture(
//            sections: sections
//        )
//        
//        // Sum of array
//        let expected = arr.reduce(0) { $0 + $1 }
//        
//        let result = meditation.totalDuration
//        
//        XCTAssertEqual(result, expected)
//    }
//    
//    func test_Equatable() {
//        for _ in 1 ... 10 {
//            let id = Lorem.title
//            let sections = [MeditationSection].fixture(numElements: 20)
//            let title = Lorem.title
//            let subtitle = Lorem.title
//            
//            let meditation1 = Meditation.fixture(
//                id: id,
//                title: title,
//                subtitle: subtitle,
//                sections: sections
//            )
//            
//            let meditation2 = Meditation.fixture(
//                id: id,
//                title: title,
//                subtitle: subtitle,
//                sections: sections
//            )
//            
//            XCTAssertEqual(meditation1, meditation2)
//        }
// 
//    }
//}
//
//extension Meditation {
//    static func fixture(
//        id: String = .fixture(),
//        title: String = .fixture(),
//        subtitle: String = .fixture(),
//        sections: [MeditationSection] = .fixture(numElements: 10)
//    ) -> Meditation {
//        return .init(
//            id: id,
//            title: title,
//            subtitle: subtitle,
//            sections: sections
//        )
//    }
//}
