//
//  MeditationStats.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 05.07.23.
//

import XCTest
@testable import MindfulMaker

final class MeditationStatsTest: XCTestCase {
    let sessions = Int.random(in: 1...100)
    let totalMeditationTime = Int.random(in: 1...1000)
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }


    func test_lastMeditatedValue_1() throws {
        let lastMeditated: Date? = nil
        let stats = MeditationStats(
            lastMeditated: lastMeditated,
            sessions: sessions,
            totalMeditationTime: totalMeditationTime)
        
        XCTAssertEqual(stats.lastMeditatedValue, "Not Yet".localized())
        XCTAssertEqual(stats.sessionValue, "\(sessions)")
        XCTAssertEqual(stats.totalMeditationTimeValue, Utils.toMinuteOrSecondsString(totalMeditationTime))
    }
    
    func test_lastMeditatedValue_2() throws {
        let lastMeditated: Date? = Date()
        
        let stats = MeditationStats(
            lastMeditated: lastMeditated,
            sessions: sessions,
            totalMeditationTime: totalMeditationTime)
        
        XCTAssertEqual(stats.lastMeditatedValue, "Today".localized())
        XCTAssertEqual(stats.sessionValue, "\(sessions)")
        XCTAssertEqual(stats.totalMeditationTimeValue, Utils.toMinuteOrSecondsString(totalMeditationTime))
    }
    
    func test_lastMeditatedValue_3() throws {
        let randomDays = Int.random(in: 1...14)
        let lastMeditated: Date? = create_date_object(daysInFuture: randomDays)
        
        let stats = MeditationStats(
            lastMeditated: lastMeditated,
            sessions: sessions,
            totalMeditationTime: totalMeditationTime)
        
        XCTAssertEqual(stats.lastMeditatedValue, String(format: "days_ago_format".localized(), randomDays))
        XCTAssertEqual(stats.sessionValue, "\(sessions)")
        XCTAssertEqual(stats.totalMeditationTimeValue, Utils.toMinuteOrSecondsString(totalMeditationTime))
    }
    
    func test_lastMeditatedValue_4() throws {
        let lastMeditated: Date? = create_date_object(daysInFuture: 1)
        
        let stats = MeditationStats(
            lastMeditated: lastMeditated,
            sessions: sessions,
            totalMeditationTime: totalMeditationTime)
        
        XCTAssertEqual(stats.lastMeditatedValue, "Yesterday".localized())
        XCTAssertEqual(stats.sessionValue, "\(sessions)")
        XCTAssertEqual(stats.totalMeditationTimeValue, Utils.toMinuteOrSecondsString(totalMeditationTime))
    }
    
    // Helper Method
    private func create_date_object(daysInFuture: Int) -> Date? {
        let currentDate = Date()
        
        var dateComponents = DateComponents()
        dateComponents.day = daysInFuture
        
        return Calendar.current.date(byAdding: dateComponents, to: currentDate)!
    }

}
