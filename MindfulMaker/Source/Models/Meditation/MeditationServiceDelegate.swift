//
//  MeditationDelegate.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

protocol MeditationServiceDelegate {
    func meditationService(_ meditationService: MeditationService, timeLeftInSeconds: Int)
    func meditationService(_ meditationService: MeditationService, sectionChanged: MeditationSection)
    func meditationService(_ meditationService: MeditationService, oldState: MeditationState, newState: MeditationState)
}
