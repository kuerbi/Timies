//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFoundation
import RealmSwift

enum MeditationState {
    case none
    case started
    case runs
    case pause
    case resume
    case prefinished
    case finished
    case canceled
}

protocol MeditationServiceDelegate {
    func meditationService(_ meditationService: MeditationService, currentTimeLeft: Int, totalTimeLeft: Int)
    func meditationService(_ meditationService: MeditationService, sectionChanged: MeditationSection)
    func meditationService(_ meditationService: MeditationService, oldState: MeditationState, newState: MeditationState)
}

protocol MeditationService: AnyObject {
    var delegate: MeditationServiceDelegate? { get set }
    var meditation: Meditation { get set }
    var meditationSession: MeditationSession? { get }
    var meditationDuration: Int { get set }
    var totalMeditationDuration: Int { get set }
    var totalMeditationTimePassed: Int { get set }
    var currentSectionNumber: Int { get }
    var currentDurationSectionNumber: Int { get }
    var isActive: Bool { get }
    var state: MeditationState { get }
    var hasSkippedCurrentSection: Bool { get set }
    var isInterrupted: Bool { get set }
    var repository: MeditationRepository! { get set }
    var audioService: AudioService { get set }
    var summaryService: SummaryService { get }
    var meditationHasChanges: Bool { get }
    var pauseCounter: Int { get }
    var endedEarly: Bool { get }
    
    var currentTimeLeft: Int { get set }
    var totalTimeLeft: Int { get set }

    var startDate: Date? { get }
    var endDate: Date? { get } 
    
    init(audioService: AudioService, summaryService: SummaryService, repository: MeditationRepository)
    
    func currentTimerSection() -> MeditationSection
    func changeState(_ meditationState: MeditationState)
    func lastDurationSectionNumber() -> Int
    func interrupted()
    func prestart()
    func start()
    func resume()
    func pause()
    func playPreviewMusic()
    func stopMusic()
    func stopPreviewMusic()
    func prefinish(endedEarly: Bool)
    func cancel()
    func nextSection()
    func skipSection()
    func makeCopyOfMeditation()
    func resetMeditation()
    func preloadNextAudioSection()
    func preloadAllAudioSections()
    
    // Haben wir Daten die geladen werden müssen?
    func hasLoads() -> Bool
    
    func finish(withMood mood: Mood2)
    func updateMeditation()
    func createMeditation()
    func createOrUpdateMeditation(update: Bool, completion: (Bool) -> Void)
    func delete(section: MeditationSection?)
    func insertSectionAt(_ section: MeditationSection, at: Int)
    func updateSectionAt(_ section: MeditationSection, at: Int)
    func archiveMeditation()
}
