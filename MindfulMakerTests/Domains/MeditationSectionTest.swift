////
////  MeditationSectionTest.swift
////  MindfulMakerTests
////
////  Created by Michael Golenia on 02.07.23.
////
//
//
//import XCTest
//import LoremSwiftum
//@testable import MindfulMaker
//
//final class MeditationSectionTest: XCTestCase {
//    func test_pauseReturnsMeditationSectionWithTypePause() throws {
//        let duration = Int.random(in: 1...1000)
//        
//        let expect = MeditationSection.fixture(duration: duration, type: .pause)
//        let result = MeditationSection.pause(duration: duration)
//        
//        XCTAssertEqual(expect.type, result.type)
//        XCTAssertEqual(expect.duration, result.duration)
//    }
//    
//    func test_timerReturnsMeditationSectionWithTypeTimer() throws {
//        let duration = Int.random(in: 1...1000)
//        
//        let expect = MeditationSection.fixture(duration: duration, type: .timer)
//        let result = MeditationSection.timer(duration: duration)
//        
//        XCTAssertEqual(expect.type, result.type)
//        XCTAssertEqual(expect.duration, result.duration)
//    }
//    
//    func test_musicReturnsMeditationSectionWithTypeMusic() throws {
//        let duration = Int.random(in: 1...1000)
//        let source: Source = .local
//        let path = Lorem.url
//        
//        let expect = MeditationSection(type: .music, duration: duration, source: source, path: path)
//        
//        let result = MeditationSection.music(
//            path: path,
//            source: source,
//            duration: duration
//        )
//        
//        XCTAssertEqual(expect.type, result.type)
//        XCTAssertEqual(expect.path, result.path)
//        XCTAssertEqual(expect.source, result.source)
//        XCTAssertEqual(expect.duration, result.duration)
//    }
//    
//    func test_soundReturnsMeditationSectionWithTypeSound() throws {
//        let duration = Int.random(in: 1...1000)
//        let source: Source = .local
//        let path = Lorem.url
//        
//        let expect = MeditationSection(type: .sound, duration: duration, source: source, path: path)
//        
//        let result = MeditationSection.sound(
//            path: path,
//            source: source,
//            duration: duration
//        )
//        
//        XCTAssertEqual(expect.type, result.type)
//        XCTAssertEqual(expect.path, result.path)
//        XCTAssertEqual(expect.source, result.source)
//        XCTAssertEqual(expect.duration, result.duration)
//    }
//    
//    func test_Equatable() throws {
//        let meditationSection1 = MeditationSection.fixture()
//        
//    }
//}
//
//extension MeditationSection {
//    public static func fixture(
//        duration: Int = Int.random(in: 0...100),
//        type: SectionType
//    ) -> MeditationSection {
//        return MeditationSection(
//            type: type,
//            duration: duration,
//            source: .local, // <- TODO: REPLACE WITH RANDOM SOURCE
//            path: Lorem.url
//        )
//    }
//    
//    public static func fixture(
//        duration: Int = Int.random(in: 0...100)
//    ) -> MeditationSection {
//        return MeditationSection(
//            type: .guide, // <- TODO: REPLACE WITH RANDOM TYPE
//            duration: duration,
//            source: .local, // <- TODO: REPLACE WITH RANDOM SOURCE
//            path: Lorem.url
//        )
//    }
//}
//
//extension [MeditationSection] {
//    static func fixture(numElements: Int) -> [MeditationSection] {
//        var sections: [MeditationSection] = []
//        
//        for _ in 0...numElements {
//            sections.append(MeditationSection.fixture(
//                duration: Int.random(in: 1...100),
//                type: .timer
//            ))
//        }
//        
//        return sections
//    }
//}
