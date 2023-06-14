//
//  MeditationDelegate.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

protocol MeditationDelegate {
    func meditation(_ meditation: Meditation, timeString: String)
    func meditation(_ meditation: Meditation, sessionChanged: MeditationSession)
    func meditation(_ meditation: Meditation, isStarted: Bool)
    func meditation(_ meditation: Meditation, changedState: MeditationState)
}
