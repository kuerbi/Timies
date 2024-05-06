//
//  StatsRepositoryTest.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 30.04.24.
//

import XCTest
import RealmSwift

@testable import MindfulMaker

final class StatsRepositoryTest: RepositoryTest {
    var sessionRepository: SessionRepository!
    var statsRepository: StatsRepository!
    
    override func setUp() {
        super.setUp()
        
        sessionRepository = SessionRepositoryImpl()
        statsRepository = StatsRepositoryImpl()
        
        sessionRepository.deleteAll()
    }
    
    func testLoadStatsIsEmpty() throws {
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.firstMeditation, nil)
        XCTAssertEqual(stats.lastMeditated, nil)
        XCTAssertEqual(stats.totalMeditationTime, 0)
        XCTAssertEqual(stats.sessions, 0)
        XCTAssertEqual(stats.lastSessionDuration, 0)
        XCTAssertEqual(stats.longestSessionDuration, 0)
        XCTAssertEqual(stats.currentStreak, 0)
        XCTAssertEqual(stats.longestStreak, 0)
        XCTAssertEqual(stats.lastMood, 0)
        XCTAssertEqual(stats.mostCommonMood, 0)
    }
    
    func testLoadStatsWithOneSession() throws {
        let date = Date.now
        let mood = 3
        let lastSessionDuration: TimeInterval = 60 * 20
        
        sessionRepository.save(
            meditationSession:
                MeditationSession(
                    meditationId: "0",
                    name: "",
                    startDate: date,
                    endDate: date.addingTimeInterval(lastSessionDuration),
                    duration: Seconds(lastSessionDuration),
                    mood: mood,
                    notes: [],
                    numPaused: 0,
                    canceled: false,
                    canceledReason: ""
                )
        )
                
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.firstMeditation, date)
        XCTAssertEqual(stats.lastMeditated, date)
        XCTAssertEqual(stats.totalMeditationTime, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.sessions, 1)
        XCTAssertEqual(stats.lastSessionDuration, lastSessionDuration)
        XCTAssertEqual(stats.longestSessionDuration, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.currentStreak, 1)
        XCTAssertEqual(stats.longestStreak, 1)
        XCTAssertEqual(stats.lastMood, mood)
        XCTAssertEqual(stats.mostCommonMood, mood)
    }
    
    func testLoadStatsWithTwoSessions() throws {
        let dates: [Date] = [Date.now.addDays(-1), Date.now]
        let moods: [Int] = [3, 3]
        let lastSessionDuration: TimeInterval = 60 * 20
        
        for i in 0...dates.count - 1 {
            sessionRepository.save(
                meditationSession:
                    MeditationSession(
                        meditationId: "0",
                        name: "",
                        startDate: dates[i],
                        endDate: dates[i].addingTimeInterval(lastSessionDuration),
                        duration: Seconds(lastSessionDuration),
                        mood: moods[i],
                        notes: [],
                        numPaused: 0,
                        canceled: false,
                        canceledReason: ""
                    )
            )
        }

        
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.firstMeditation, dates.first)
        XCTAssertEqual(stats.lastMeditated, dates.last)
        XCTAssertEqual(stats.totalMeditationTime, Seconds(2 * lastSessionDuration))
        XCTAssertEqual(stats.sessions, 2)
        XCTAssertEqual(stats.lastSessionDuration, lastSessionDuration)
        XCTAssertEqual(stats.longestSessionDuration, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.currentStreak, 2)
        XCTAssertEqual(stats.longestStreak, 2)
        XCTAssertEqual(stats.lastMood, moods.last)
        XCTAssertEqual(stats.mostCommonMood, 3)
    }
    
    func testLoadStatsWithAlotOfSessions() throws {
        let dates: [Date] = [
            Date.now.addDays(-9),
            Date.now.addDays(-8),
            Date.now.addDays(-5),
            Date.now.addDays(-2),
            Date.now.addDays(-1),
            Date.now
        ]
        let moods: [Int] = [3, 2, 3, 2, 2, 2]
        let lastSessionDuration: TimeInterval = 60 * 20
        
        for i in 0...dates.count - 1 {
            sessionRepository.save(
                meditationSession:
                    MeditationSession(
                        meditationId: "0",
                        name: "",
                        startDate: dates[i],
                        endDate: dates[i].addingTimeInterval(lastSessionDuration),
                        duration: Seconds(lastSessionDuration),
                        mood: moods[i],
                        notes: [],
                        numPaused: 0,
                        canceled: false,
                        canceledReason: ""
                    )
            )
        }

        
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.firstMeditation, dates.first)
        XCTAssertEqual(stats.lastMeditated, dates.last)
        XCTAssertEqual(stats.totalMeditationTime, Seconds(6 * lastSessionDuration))
        XCTAssertEqual(stats.sessions, 6)
        XCTAssertEqual(stats.lastSessionDuration, lastSessionDuration)
        XCTAssertEqual(stats.longestSessionDuration, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.currentStreak, 2)
        XCTAssertEqual(stats.longestStreak, 3)
        XCTAssertEqual(stats.lastMood, moods.last)
        XCTAssertEqual(stats.mostCommonMood, 2)
    }
    
    func testLoadStatsWithOnePlusOneSession() throws {
        let dates: [Date] = [Date.now.addDays(-2), Date.now]
        let moods: [Int] =  [3, 2]
        let lastSessionDuration: TimeInterval = 60 * 20
        
        for i in 0...dates.count - 1 {
            sessionRepository.save(
                meditationSession:
                    MeditationSession(
                        meditationId: "0",
                        name: "",
                        startDate: dates[i],
                        endDate: dates[i].addingTimeInterval(lastSessionDuration),
                        duration: Seconds(lastSessionDuration),
                        mood: moods[i],
                        notes: [],
                        numPaused: 0,
                        canceled: false,
                        canceledReason: ""
                    )
            )
        }
        
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.firstMeditation, dates.first)
        XCTAssertEqual(stats.lastMeditated, dates.last)
        XCTAssertEqual(stats.totalMeditationTime, Seconds(2 * lastSessionDuration))
        XCTAssertEqual(stats.sessions, 2)
        XCTAssertEqual(stats.lastSessionDuration, lastSessionDuration)
        XCTAssertEqual(stats.longestSessionDuration, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.currentStreak, 1)
        XCTAssertEqual(stats.longestStreak, 1)
        XCTAssertEqual(stats.lastMood, moods.last)
        XCTAssertEqual(stats.mostCommonMood, 2)
    }
    
    func testLoadStatsLastMeditationDayLongAgo() throws {
        let dates: [Date] = [Date.now.addDays(-2), Date.now.addDays(-3), Date.now.addDays(-4)]
        let moods: [Int] =  [3, 2, 3]
        let lastSessionDuration: TimeInterval = 60 * 20
        
        for i in 0...dates.count - 1 {
            sessionRepository.save(
                meditationSession:
                    MeditationSession(
                        meditationId: "0",
                        name: "",
                        startDate: dates[i],
                        endDate: dates[i].addingTimeInterval(lastSessionDuration),
                        duration: Seconds(lastSessionDuration),
                        mood: moods[i],
                        notes: [],
                        numPaused: 0,
                        canceled: false,
                        canceledReason: ""
                    )
            )
        }
        
        let stats = statsRepository.loadStats()
        
        XCTAssertEqual(stats.totalMeditationTime, Seconds(3 * lastSessionDuration))
        XCTAssertEqual(stats.sessions, 3)
        XCTAssertEqual(stats.lastSessionDuration, lastSessionDuration)
        XCTAssertEqual(stats.longestSessionDuration, Seconds(lastSessionDuration))
        XCTAssertEqual(stats.currentStreak, 0)
        XCTAssertEqual(stats.longestStreak, 0)
        XCTAssertEqual(stats.lastMood, moods.last)
        XCTAssertEqual(stats.mostCommonMood, 3)
    }
}
