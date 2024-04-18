//
//  SummaryService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import Foundation

protocol SummaryService {
    var meditationService: MeditationService! { get set }
    var sessionRepository: SessionRepository! { get set }
    var noteRepository: NoteRepository! { get set }

    func meditationName() -> String
    func numMeditated() -> Int
    func duration() -> Int
    func numPaused() -> Int
    func prematureTerminated() -> Bool
    func numNotes() -> Int
//    func mood() -> Mood2
}

class SummaryServiceImpl: SummaryService {
    weak var meditationService: MeditationService!
    var sessionRepository: SessionRepository!
    var noteRepository: NoteRepository!
    
    func meditationName() -> String {
        guard let meditationService = meditationService else { return "" }

        return meditationService.meditation.title
    }
    
    func numMeditated() -> Int {
        guard let meditationService = meditationService else { return 0 }
        
        return sessionRepository.count(byMeditation: meditationService.meditation)
    }
    
    func duration() -> Int {
        guard let meditationService = meditationService else { return 0 }

        return meditationService.meditationDuration
    }
    
    func numPaused() -> Int {
        print("NUM PAUSED???")
        guard let meditationService = meditationService else { return 0 }
        print("NUM PAUSED!!!")

        return meditationService.pauseCounter - (meditationService.endedEarly ? 1 : 0)
    }
    
    func prematureTerminated() -> Bool {
        guard let meditationService = meditationService else { return false }

        return meditationService.endedEarly
    }
    
    func numNotes() -> Int {
        guard let meditationService = meditationService else { return 0 }

        return noteRepository.countNotes(byMeditationId: meditationService.meditation.id)
    }
    
//    func mood() -> Mood2 {
//        .calm
//    }
}
