//
//  Meditation.swift
//  MeditationApp
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFoundation
import RealmSwift

class MeditationService: NSObject, AVAudioPlayerDelegate {
    static var main = MeditationService()

    var delegate: MeditationDelegate?
    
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
    private var hasSkipppedNextSection = false

    private var sections: [MeditationSection] = [] {
        didSet {
            cachedLastDurationSectionNumber = nil
        }
    }
    private var meditationObject: MeditationObject?
    private var startDate: Date?
    private var endDate: Date?
    
    let realm = try! Realm()
    
    var numberOfSections: Int {
        return sections.count
    }
    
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
    
    private var cachedLastDurationSectionNumber: Int?
    
    func lastDurationSectionNumber() -> Int {
        if let cachedLastDurationSectionNumber = cachedLastDurationSectionNumber {
            return cachedLastDurationSectionNumber
        } else {
            var durationSectionNumber = 0
            var c = 0
            
            for section in sections {
                if (section.type == .duration) {
                    durationSectionNumber = c
                    c += 1
                }
            }
            
            cachedLastDurationSectionNumber = durationSectionNumber
            
            return durationSectionNumber
        }
    }
    
    func initWithDataFromRealm(_ meditationObject: MeditationObject) {
        self.meditationObject = meditationObject
        
        // Set title and subtitle
        title = meditationObject.title
        subtitle = meditationObject.subtitle
        
        // Empty all sections
        self.sections = []
        
        // Add all sections
        meditationObject.sectionObjects.forEach { sectionObject in
            let section = sectionObject.toMeditationSection()
            self.sections.append(section)
        }
        
        // Add final section
        self.sections.append(MeditationSection.final())
    }
        
    func setSections(_ sections: [MeditationSection]) {
        self.sections = sections
        
        // we need to add a last section so that the previous section gets executed
        self.sections.append(MeditationSection.final())
    }
    
    func interrupted() {
        pause()
        isInterrupted = true
    }
    
    func start() {
        // Stop Audio
        self.audioPlayer?.stop()
        self.audioPlayer = nil
        
        _paused = false
        _isActive = true
        isInterrupted = false
        _currentSectionNumber = 0
        _totalDuration = 0
        
        startDate = Date()
        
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
        saveSeconds = seconds
        
        if forceStop {
            self.audioPlayer?.stop()
        } else {
            self.audioPlayer?.setVolume(0.0, fadeDuration: 2)
        }
        
        _paused = true
        timer?.invalidate()
        timer = nil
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
    
    
    func finish(withMood mood: Moods) {
        // Save Session
        let meditationSessionObject = MeditationSessionObject()
        
        meditationSessionObject.meditation = meditationObject
        meditationSessionObject.startDate = startDate!
        meditationSessionObject.totalDuration = totalDuration
        meditationSessionObject.mood = mood
        meditationSessionObject.endDate = Date()
        
        try! realm.write {
            realm.add(meditationSessionObject)
        }
        
        self.audioPlayer?.setVolume(0.0, fadeDuration: 1)
        
        changeState(.finished)
    }
    
    
    func prefinish() {
        endMeditation()
        changeState(.prefinished)
    }
    
    private func prepareSound() {
        guard let soundName = sections[self.currentSectionNumber].soundName else { return }
        
        do {
            if let audioData = Utils.soundNameToAudioData(soundName) {
                self.audioPlayer = try AVAudioPlayer(data: audioData)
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
        }
    }
        
    func skipSection() {
        // Only when we have a next section and the skip process is done we can skip the section
        if hasNextSection() && !hasSkipppedNextSection {
            nextSection()
            hasSkipppedNextSection = true
            timer?.fire()
        }
    }
    
    private func executeSections() {
        if hasNextSection() {
            if currentSection.type == .sound {
                self.prepareSound()
                self.audioPlayer?.play()
                
                if self.hasSkipppedNextSection {
                    self.hasSkipppedNextSection = false
                    executeSections()
                }
                
                nextSection()
                executeSections()
            } else if currentSection.type == .duration {
                if currentSection.duration == 0 {
                    if self.hasSkipppedNextSection {
                        self.hasSkipppedNextSection = false
           
                        executeSections()
                    }
                    
                    nextSection()
                    executeSections()
                } else {
                    if self.hasSkipppedNextSection {
                        self.hasSkipppedNextSection = false
           
                        executeSections()
                    }
                    
                    // only create a timer if we have none
                    if timer == nil {
                        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in                          
                            if self.hasSkipppedNextSection {
                                self.hasSkipppedNextSection = false
                                self.timer?.invalidate()
                                self.timer = nil
                                self.executeSections()
                            } else {
                                self.delegate?.meditation(self, timeLeftInSeconds: self.timeLeftInSeconds)

                                if !self._paused {
                                    if self.seconds < self.currentSection.duration {
                                        if !self.hasSkipppedNextSection {
                                            self.seconds += 1
                                        }
                                       
                                        // Don't count the prepare time as meditation duration
                                        if self.currentSectionNumber != 0 {
                                            if !self.hasSkipppedNextSection {
                                                self._totalDuration += 1
                                            }
                                        }
                                    } else {
                                        self.timer?.invalidate()
                                        self.timer = nil
                                        
                                        self.nextSection()
                                        self.executeSections()
                                    }
                                }
                            }
                            

                            
                        }
                        
                        timer?.fire()
                    }
   
               
                }
            }
        } else {
            prefinish()
        }
    }
    
    private func startSections() {
        executeSections()
    }
}
