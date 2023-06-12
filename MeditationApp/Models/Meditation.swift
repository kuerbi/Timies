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
    var currentSessionNumber: Int = 0
    
    func start(withSessions sessions: [MeditationSession]) {
        if meditationTimer == nil {
            var seconds = 0
            
            self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(sessions[currentSessionNumber].duration - seconds))
            self.delegate?.meditation(self, sessionChanged: sessions[currentSessionNumber])
            
            meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if seconds < sessions[self.currentSessionNumber].duration {
                    seconds += 1
                    self.delegate?
                        .meditation(self, timeString: Utils.secondsToClockFormat(sessions[self.currentSessionNumber].duration - seconds))
                } else {
                    // session ends
                    if self.currentSessionNumber < sessions.count - 1 {
                        seconds = 0
                        self.currentSessionNumber += 1
                        
                        self.delegate?.meditation(self, sessionChanged: sessions[self.currentSessionNumber])
                        
                        self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(sessions[self.currentSessionNumber].duration - seconds))
                    } else {
                        print("Meditation Ends")
                        timer.invalidate()
                    }
                    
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
