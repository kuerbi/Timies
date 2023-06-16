//
//  MeditationDelegate.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

protocol MeditationDelegate {
    func meditation(_ meditation: Meditation, timeLeftInSeconds: Int)
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSection)
    func meditation(_ meditation: Meditation, oldState: MeditationState, newState: MeditationState)
    func meditation(_ meditation: Meditation, timerPaused: Bool)

}
