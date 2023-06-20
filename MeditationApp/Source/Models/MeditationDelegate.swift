//
//  MeditationDelegate.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

protocol MeditationDelegate {
    func meditation(_ meditation: MeditationService, timeLeftInSeconds: Int)
    func meditation(_ meditation: MeditationService, sessionChanged: MeditationSection)
    func meditation(_ meditation: MeditationService, oldState: MeditationState, newState: MeditationState)
}
