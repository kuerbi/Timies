//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFAudio

class Meditation {
    // TODO: Implement Super Pause if super pause is on it means the user sees the finish or the cancel dialog and the timer is not running 
    
    var delegate: MeditationDelegate?
    
    private var meditationTimer: Timer?
    private var currentSessionNumber: Int = 0
    private var _runs: Bool = false
    private var audioPlayer: AVAudioPlayer?
    
    private var _isActive: Bool = false
    
    var currentSession: MeditationSession {
        return meditationSessions[currentSessionNumber]
    }
    
    var runs: Bool {
        get {
            return _runs
        }
    }
    
    var isActive: Bool {
        get {
            return _isActive
        }
    }
    
    private var _state: MeditationState = .none
    var state: MeditationState {
        get {
            return _state
        }
    }
    
    private var seconds: Int = 0
    private var saveSeconds: Int = 0
    private var meditationSessions: [MeditationSession] = []
    
    var mainSession: MeditationSession?
    
    private func changeState(_ meditationState: MeditationState) {
        let lastState = _state
        _state = meditationState
    
        delegate?.meditation(self, oldState: lastState, newState: _state)
    }
    
    func setSessions(_ sessions: [MeditationSession]) {
        meditationSessions = sessions
    }
    
    func start() {
        changeState(.started)
        resume()
        _isActive = true
    }
    
    func pauseTimer() {
        saveSeconds = seconds
        _runs = false
        meditationTimer?.invalidate()
    }
    
    func resumeTimer() {
        seconds = saveSeconds
        resume()
    }
    
    func pause() {
        saveSeconds = seconds
        meditationTimer?.invalidate()
        self.audioPlayer?.pause()
        _runs = false
        changeState(.pause)
    }
    
    func finish() {
        meditationTimer?.invalidate()
        meditationTimer = nil
        _runs = false
        _isActive = false
        seconds = 0
        saveSeconds = 0
        currentSessionNumber = 0
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        changeState(.finished)
        changeState(.none)
    }
    
    private func playSound() {
        do {
            if let soundUrl = meditationSessions[self.currentSessionNumber].soundUrl {
                self.audioPlayer = try AVAudioPlayer(contentsOf: soundUrl)
                self.audioPlayer?.play()
            }
        } catch {
            
        }
    }
    
    func cancel() {
        _runs = false
        _isActive = false
        seconds = 0
        saveSeconds = 0
        currentSessionNumber = 0
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        changeState(.canceled)
        changeState(.none)
    }
    
    func resume() {
        if !_runs {
            audioPlayer?.play()
            self.seconds = saveSeconds
            _runs = true
            changeState(.runs)
            
            self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(meditationSessions[currentSessionNumber].duration - seconds))
            self.delegate?.meditation(self, sessionChanged: meditationSessions[currentSessionNumber])
            
            meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if self.seconds < self.meditationSessions[self.currentSessionNumber].duration {
                    self.seconds += 1
                    let timeLeftInSeconds = self.meditationSessions[self.currentSessionNumber].duration - self.seconds
                    self.delegate?
                        .meditation(self, timeString: Utils.secondsToClockFormat(timeLeftInSeconds))
                    
                    if timeLeftInSeconds <= 0 {
                        self.playSound()
                    }
                    } else {
                        if self.currentSessionNumber < self.meditationSessions.count - 1 {
                            self.seconds = 0
                            self.currentSessionNumber += 1
                            
                            self.delegate?.meditation(self, sessionChanged: self.meditationSessions[self.currentSessionNumber])
                            
                            self.delegate?.meditation(self, timeString: Utils.secondsToClockFormat(self.meditationSessions[self.currentSessionNumber].duration - self.seconds))
                        } else {
                            // We are at the end of all sessions
                            self.changeState(.finished)
                            
                            timer.invalidate()
                            
                            self.currentSessionNumber = 0
                            self.saveSeconds = 0
                            self._runs = false
                            self.meditationTimer = nil
                        }
                }
            }
        }
    }
}
