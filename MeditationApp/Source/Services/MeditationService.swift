//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFoundation

class MeditationService: NSObject, AVAudioPlayerDelegate {
    var delegate: MeditationDelegate?
    
    static var main = MeditationService()
    
    private var timer: Timer?
    private var audioPlayer: AVAudioPlayer?
    private var _isActive: Bool = false
    private var _finishedPlaying: Bool = false
    private var _timeLeftInSeconds: Int = 0
    private var _paused: Bool = false
    private var _currentSectionNumber: Int = 0
    private var seconds: Int = 0
    private var _totalDuration: Int = 0
    private var saveSeconds: Int = 0
    private var sections: [MeditationSection] = []
    
    var isInterrupted: Bool = false
    
    var title: String = "Mindfullness"
    var subtitle: String = "Silent"
    
    var totalDuration: Int {
        get {
            _totalDuration
        }
    }
    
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
        return self.currentSection.duration - self.seconds
    }
    
    /// Returns the progress of the meditation 0.5 means the meditation is 50% completed
    var progress: CGFloat {
        get {
            CGFloat(self.seconds) / CGFloat(currentSection.duration)
        }
    }
    
    var currentSection: MeditationSection {
        return sections[currentSectionNumber]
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
    
    override private init() { }
    
    deinit {
        timer?.invalidate()
        timer = nil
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
    
    func initWithMeditationDTO(_ dto: MeditationObject) {
        title = dto.title
        subtitle = dto.subtitle
        
        dto.meditationSectionsDTO.forEach { section in
//            print("Type: \(section.type)")
//            print(section.duration)
//            print(section.data)
        }
    }
        
    func setSections(_ sections: [MeditationSection]) {
        self.sections = sections
    }
    
    func interrupted() {
        pause()
        isInterrupted = true
    }
    
    func start() {
        // Reset
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        
        _paused = false
        _isActive = true
        isInterrupted = false
        _currentSectionNumber = 0
        _totalDuration = 0
        
        changeState(.started)
        
        self.delegate?.meditation(self, sectionChanged: currentSection)
        
        resume()
    }
    
    func resume() {
        if state != .runs {
            if !_finishedPlaying {
                self.audioPlayer?.volume = 1.0
                self.audioPlayer?.play()
            }
      
            seconds = saveSeconds
            _paused = false
            
            changeState(.runs)
            
            startSections()
        }
    }
        
    func resumeTimer() {
        seconds = saveSeconds
        _paused = false
    }
    
    func pause(forceStop: Bool = false) {
        print("Pause: \(forceStop)")
        
        saveSeconds = seconds
        
        if forceStop {
            self.audioPlayer?.stop()
        } else {
            self.audioPlayer?.setVolume(0.0, fadeDuration: 2)
        }
        
        _paused = true
        changeState(.pause)
    }
    
    private func endMeditation() {
        timer?.invalidate()
        timer = nil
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
            if let soundUrl = sections[self.currentSectionNumber].soundUrl {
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
    
    private func hasNextSection() -> Bool {
        return self.currentSectionNumber < self.sections.count - 1
    }
        
    func nextSection()  {
        if hasNextSection() {
            self.seconds = 0
            self._currentSectionNumber += 1
            
            self.delegate?.meditation(self, sectionChanged: self.currentSection)
            
            if timeLeftInSeconds != 0 {
                self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
            }
        }
    }
    
    private func executeSection() {
        if currentSection.hasNotExecuted() {
            if currentSection.type == .sound {
                self.prepareSound()
                self.audioPlayer?.play()
                
                if hasNextSection() {
                    nextSection()
                    executeSection()
                } else {
                    finish()
                }
            } else if currentSection.type == .duration {
                if currentSection.duration == 0 {
                    if hasNextSection() {
                        nextSection()
                        executeSection()
                    } else {
                        finish()
                    }
                } else {
                    if self.currentSection.type == .duration {
                        self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
                    }
                    
                    timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                        if !self._paused {
                            if self.seconds < self.currentSection.duration {
                                self.seconds += 1
                                self._totalDuration += 1

                                if self.currentSection.type == .duration {
                                    self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
                                }
                            } else {
                                if self.hasNextSection() {
                                    timer.invalidate()
                                    self.nextSection()
                                    self.executeSection()
                                } else {
                                    self.finish()
                                }
                            }
                        }
                    }
                }
            }
            
            currentSection.executeOnce()
        }
    }
    
    private func startSections() {
        print("Start Sections")
        executeSection()
    }
    
//    private func startTimer() {
//        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
//            if self.seconds < self.currentSection.duration {
//                self.seconds += 1
//                self._totalDuration += 1
//
//                if self.currentSection.type == .duration {
//                    self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)
//                }
//            } else {
//                if let _ = self.nextSection() {
//                   // self.executeSection()
//                } else {
//                    self.finish()
//                }
//            }
//        }
//    }
}
