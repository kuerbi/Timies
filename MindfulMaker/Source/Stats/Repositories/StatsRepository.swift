//
//  MeditationSessionRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

protocol StatsRepository: AnyObject {
    func loadStats() -> MeditationStats
}
