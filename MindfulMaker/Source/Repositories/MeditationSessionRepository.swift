//
//  MeditationSessionRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

protocol MeditationSessionRepository {
    func loadStats() -> MeditationStats
    func loadAllSessions() -> [MeditationSession]
    func save(meditationSession: MeditationSession)
}
