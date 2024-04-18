//
//  SummaryService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import Foundation

protocol SummaryService {
    var meditationService: MeditationService { get set }
    var sessionRepository: SessionRepository { get }
    var noteRepository: NoteRepository { get }

    func meditationName() -> String
    func numMeditated() -> Int
    func duration() -> Int
    func numPaused() -> Int
    func prematureTerminated() -> Bool
    func numNotes() -> Int
//    func mood() -> Mood2
}

class SummaryServiceImpl: SummaryService {
    var meditationService: MeditationService
    var sessionRepository: SessionRepository
    var noteRepository: NoteRepository

    init(
        meditationService: MeditationService,
        sessionRepository: SessionRepository,
        noteRepository: NoteRepository
    ) {
        self.meditationService = meditationService
        self.sessionRepository = sessionRepository
        self.noteRepository = noteRepository
    }
    
    func meditationName() -> String {
        return meditationService.meditation.title
    }
    
    func numMeditated() -> Int {
        return sessionRepository.count(byMeditation: meditationService.meditation)
    }
    
    func duration() -> Int {
        return meditationService.meditationDuration
    }
    
    func numPaused() -> Int {
        return meditationService.pauseCounter - (meditationService.endedEarly ? 1 : 0)
    }
    
    func prematureTerminated() -> Bool {
        return meditationService.endedEarly
    }
    
    func numNotes() -> Int {
        return noteRepository.countNotes(byMeditationId: meditationService.meditation.id)
    }
    
//    func mood() -> Mood2 {
//        .calm
//    }
}
