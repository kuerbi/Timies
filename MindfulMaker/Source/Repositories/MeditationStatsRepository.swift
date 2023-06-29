//
//  MeditationStatsRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//


protocol MeditationStatsRepository {
    func getLastMeditated() -> String
    func getNumbersOfSessions() -> String
    func getTotalMeditationTime() -> String
}
