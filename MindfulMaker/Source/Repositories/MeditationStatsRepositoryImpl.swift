//
//  MeditationStatsImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

class MeditationStatsRepositoryImpl: RealmRepository, MeditationStatsRepository {
    func getLastMeditated() -> String {
        // TODO
        return "1 day ago"
    }
    
    func getNumbersOfSessions() -> String {
        return "2"
    }
    
    func getTotalMeditationTime() -> String {
        return "20 Minutes"
    }
    
    
}
