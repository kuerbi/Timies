//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

class Meditation {
    var delegate: MeditationDelegate?
    
    private var meditationTimer: Timer?
    private var currentSessionNumber: Int = 0
    private var _runs: Bool = false
    
    private var seconds: Int = 0
    private var saveSeconds: Int = 0

    var runs: Bool {
        get {
            return _runs
        }
    }

    private var meditationSessions: [MeditationSession] = []
    
    func start(withSessions sessions: [MeditationSession]) {
        meditationSessions = sessions
        resume()
    }
    
    func pause() {
        saveSeconds = seconds
        meditationTimer?.invalidate()
        _runs = false
    }
    
    func resume() {
        if !_runs {
            self.seconds = saveSeconds
            _runs = true
            delegate?.meditation(self, isStarted: true)
            
            self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(meditationSessions[currentSessionNumber].duration - seconds))
            self.delegate?.meditation(self, sessionChanged: meditationSessions[currentSessionNumber])
            
            meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if self.seconds < self.meditationSessions[self.currentSessionNumber].duration {
                    self.seconds += 1
                    self.delegate?
                        .meditation(self, timeString: Utils.secondsToClockFormat(self.meditationSessions[self.currentSessionNumber].duration - self.seconds))
                } else {
                    // session ends
                    if self.currentSessionNumber < self.meditationSessions.count - 1 {
                        self.seconds = 0
                        self.currentSessionNumber += 1
                        
                        self.delegate?.meditation(self, sessionChanged: self.meditationSessions[self.currentSessionNumber])
                        
                        self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(self.meditationSessions[self.currentSessionNumber].duration - self.seconds))
                    } else {
                        // We are at the end of all sessions
                        print("Meditation Ends")
                        self.delegate?.meditation(self, isStarted: false)
                        timer.invalidate()
                        
                        self.currentSessionNumber = 0
                        self._runs = false
                        self.meditationTimer = nil
                    }
                }
            }
        }
    }
}
