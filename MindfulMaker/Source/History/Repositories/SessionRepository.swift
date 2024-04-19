//
//  HistoryRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.04.24.
//

import Foundation

protocol SessionRepository: AnyObject {
    func loadAllSessions() -> [MeditationSession]
    func save(meditationSession: MeditationSession?)
    func update(meditationSession: MeditationSession?)
    func count(byMeditation: Meditation) -> Int
    func delete(byId: String)
    func deleteAll()
    func hasXSessions(days: Int) -> Bool
    
    var count: Int { get }
}
