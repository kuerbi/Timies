//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFAudio

class Meditation {
    var delegate: MeditationDelegate?
    
    private var meditationTimer: Timer?
    private var currentSessionNumber: Int = 0
    private var _runs: Bool = false
    private var audioPlayer: AVAudioPlayer?
    
    var runs: Bool {
        get {
            return _runs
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
        _state = meditationState
        delegate?.meditation(self, changedState: _state)
    }
    
    func start(withSessions sessions: [MeditationSession]) {
        meditationSessions = sessions
        resume()
        changeState(.runs)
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
        seconds = 0
        saveSeconds = 0
        currentSessionNumber = 0
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        changeState(.finished)
    }
    
    private func playSound() {
        print(#function)
        do {
            if let soundUrl = meditationSessions[self.currentSessionNumber].soundUrl {
                self.audioPlayer = try AVAudioPlayer(contentsOf: soundUrl)
                self.audioPlayer?.play()
            }
        } catch {
            
        }
    }
    
    func resume() {
        if !_runs {
            self.audioPlayer?.play()
            self.seconds = saveSeconds
            _runs = true
            delegate?.meditation(self, isStarted: true)
            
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
                            self.delegate?.meditation(self, isStarted: false)
                            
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
