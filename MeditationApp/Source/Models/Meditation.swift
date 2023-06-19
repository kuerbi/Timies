//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFAudio

class Meditation: NSObject, AVAudioPlayerDelegate {
    // TODO: Implement Super Pause if super pause is on it means the user sees the finish or the cancel dialog and the timer is not running 
    
    var delegate: MeditationDelegate?
    
    static var main = Meditation()
    
    private var meditationTimer: Timer?
    private var _runs: Bool = false
    private var audioPlayer: AVAudioPlayer?
    private var _isActive: Bool = false
    private var _isSuperPause: Bool = false
    private var _finishedPlaying: Bool = false
    private var _timeLeftInSeconds: Int = 0
    
    private var _paused: Bool = false
    
    private var _currentSectionNumber: Int = 0
    
    var currentSectionNumber: Int {
        get {
            _currentSectionNumber
        }
    }
    
    var paused: Bool {
        get {
            _paused
        }
    }
    
    var timeLeftInSeconds: Int {
        return currentSection.duration - self.seconds
    }
    
    /// Returns the progress of the meditation 0.5 means the meditation is 50% completed
    var progress: CGFloat {
        get {
            CGFloat(self.seconds) / CGFloat(currentSection.duration)
        }
    }
    
    var currentSection: MeditationSection {
        return meditationSections[currentSectionNumber]
    }
    
    var runs: Bool {
        get {
            return _runs
        }
    }
    
    var isSuperPause: Bool {
        get {
            return _isSuperPause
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
    private var meditationSections: [MeditationSection] = []
    
    var mainSession: MeditationSection?
    
    override private init() {
        
    }
    
    deinit {
        meditationTimer?.invalidate()
        meditationTimer = nil
        audioPlayer?.stop()
        audioPlayer = nil
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        _finishedPlaying = true
    }
    
    private func changeState(_ meditationState: MeditationState) {
        let lastState = _state
        _state = meditationState
    
        delegate?.meditation(self, oldState: lastState, newState: _state)
    }
    
    func setSessions(_ sessions: [MeditationSection]) {
        meditationSections = sessions
    }
    
  
    func start() {        
        // Reset
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        
        _paused = false
        _isActive = true
        _isSuperPause = false
        _currentSectionNumber = 0
        
        changeState(.started)
        
        self.delegate?.meditation(self, timeLeftInSeconds: timeLeftInSeconds)
        self.delegate?.meditation(self, sessionChanged: currentSection)
        
        resume()
    }
    
    func superPause() {
        saveSeconds = seconds
        _isSuperPause = true
        changeState(.superPause)
    }
    
    func superResume() {
        _isSuperPause = false
        changeState(.superResume)
        
        if !paused {
            changeState(.runs)
        }
    }
    
    func resumeTimer() {
        seconds = saveSeconds
        resume()
    }
    
    func pause() {        
        saveSeconds = seconds
        meditationTimer?.invalidate()
        self.audioPlayer?.setVolume(0.0, fadeDuration: 2)
        _runs = false
        _paused = true
        changeState(.pause)
    }
    
    private func endMeditation() {
        meditationTimer?.invalidate()
        meditationTimer = nil
        _runs = false
        _isActive = false
        seconds = 0
        saveSeconds = 0
        _currentSectionNumber = 0
    }
    
    func finish() {
        endMeditation()
        changeState(.finished)
        changeState(.none)
    }
    
    private func prepareSound() {
        do {
            if let soundUrl = meditationSections[self.currentSectionNumber].soundUrl {
                self.audioPlayer = try AVAudioPlayer(contentsOf: soundUrl)
                self.audioPlayer?.prepareToPlay()
                self.audioPlayer?.delegate = self
            } else {
                print("Soundfile not found")
            }
        } catch {
            
        }
    }
    
    func cancel() {
        endMeditation()
        
        self.audioPlayer?.setVolume(0.0, fadeDuration: 2)
        Timer.scheduledTimer(withTimeInterval: 2, repeats: false) { timer in
            self.audioPlayer?.stop()
            self.audioPlayer = nil
        }
        
        changeState(.canceled)
        changeState(.none)
    }
    
    func resume() {
        if !_runs {
            if !_finishedPlaying {
                self.audioPlayer?.volume = 1.0
                self.audioPlayer?.play()
            }
      
            seconds = saveSeconds
            _runs = true
            
            changeState(.runs)
            
            startTimer()
        }
    }
    
    func nextSection(playSound: Bool = false) -> Bool {
        if self.currentSectionNumber < self.meditationSections.count - 1 {
            self.seconds = 0
            self._currentSectionNumber += 1
            self.delegate?.meditation(self, sessionChanged: self.currentSection)
            self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
                        
            if playSound {
                self._finishedPlaying = false
                self.prepareSound()
                self.audioPlayer?.play()
            }
            
            return true
        }
        
        return false
    }
    
    private func startTimer() {
        self.delegate?
            .meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
        
        meditationTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if self._isSuperPause { return }
            
            if self.seconds < self.currentSection.duration {
                self.seconds += 1
                
                self.delegate?
                    .meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
                
                if self.timeLeftInSeconds <= 0 {
                    self._finishedPlaying = false
                    self.prepareSound()
                    self.audioPlayer?.play()
                }
                
                } else {
                    if !self.nextSection() {
                        self.finish()
                    }
            }
        }
    }
}
