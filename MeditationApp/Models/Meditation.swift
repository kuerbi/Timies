//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

class Meditation {
    var meditationTimer: Timer?
    var delegate: MeditationDelegate?
    
    func start(withSession session: MeditationSession) {
        if meditationTimer == nil {
            var seconds = 0

            meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if seconds < session.duration {
                    seconds += 1
                    self.delegate?.meditation(timeString: Utils.secondsToClockFormat(session.duration - seconds))
                } else {
                    self.delegate?.meditation(timeString: "00:00")
                    
                    timer.invalidate()
                    self.meditationTimer = nil
                }
            }
        }
    }
    
    func pause() {
        
    }
    
    func changeState() {
        
    }
}
