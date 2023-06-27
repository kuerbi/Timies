//
//  Meditation.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation
import AVFoundation
import RealmSwift

class MeditationService: NSObject {
    static var main = MeditationService()

    var delegate: MeditationDelegate?
    
    private var _isActive: Bool = false
    private var _currentSectionNumber: Int = 0
    private var _currentDurationSectionNumber: Int = 0
    
    var hasSkippedCurrentSection = false
    var _totalDuration: Int = 0
    
    private var sections: [MeditationSection] = [] {
        didSet {
            cachedLastDurationSectionNumber = nil
        }
    }
    private var meditationObject: MeditationObject?
    private var startDate: Date?
    private var endDate: Date?
    
    var audioService: AudioService = AudioService()
    
    let realm = try! Realm()
    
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
    
    var currentDurationSectionNumber: Int {
        get {
            _currentDurationSectionNumber
        }
    }
    
    /// Returns the progress of the meditation 0.5 means the meditation is 50% completed
//    var progress: CGFloat {
//        get {
//            CGFloat(self.seconds) / CGFloat(currentSection.duration)
//        }
//    }
    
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
        audioService.stopAll()
        audioService.deleteAll()
    }
    
    func changeState(_ meditationState: MeditationState) {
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
                if (section.type == .timer) {
                    durationSectionNumber = c
                    c += 1
                }
            }
            
            cachedLastDurationSectionNumber = durationSectionNumber - 1
            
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
        self.sections.append(MeditationSectionTimer(duration: 0))
    }
        
    func setSections(_ sections: [MeditationSection]) {
        self.sections = sections
        
        // we need to add a last section so that the previous section gets executed
        self.sections.append(MeditationSectionTimer(duration: 0))
    }
    
    func interrupted() {
        pause()
        isInterrupted = true
    }
    
    func start() {
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
        
        // TODO:
        // audioService.loadAll()
        
        _isActive = true
        isInterrupted = false
        _currentSectionNumber = 0
        _currentDurationSectionNumber = 0
        _totalDuration = 0
        
        startDate = Date()
        
        changeState(.started)
        
        self.delegate?.meditation(self, sectionChanged: currentSection)
        
        resume()
    }
    
    func resume() {
        if state != .runs {
            audioService.playAllAudios()
            audioService.setCorrectVolumeForAll()
                        
            currentSection.resume()
            
            changeState(.runs)
            
            startSections()
        }
    }
            
    func pause() {
        audioService.pauseAll()
        
        currentSection.pause()

        changeState(.pause)
    }
    
    private func endMeditation() {
        audioService.setVolumeForAll(0)

        Timer.scheduledTimer(withTimeInterval: 2, repeats: false) { timer in
            self.audioService.stopAll()
            self.audioService.deleteAll()
        }
        
        for section in sections {
            section.clean()
        }
        
        _isActive = false
        _currentSectionNumber = 0
    }
    
    
    func finish(withMood mood: Moods) {
        // Save Session
        let meditationSessionObject = MeditationSessionObject()
        
        meditationSessionObject.meditation = meditationObject
        meditationSessionObject.startDate = startDate!
        meditationSessionObject.duration = totalDuration
        meditationSessionObject.mood = mood
        meditationSessionObject.endDate = Date()
        
        try! realm.write {
            realm.add(meditationSessionObject)
        }
        
        audioService.setVolumeForAll(0)

        changeState(.finished)
    }
    
    func playFirstMusic() {
        for section in sections {
            if (section.type == .music) {
                DispatchQueue.global(qos: .userInteractive).async { [unowned self] in
                    audioService.loadAudio(path: section.path!, playerType: .music)
                    audioService.setVolume(0.25, playerType: .music, fadeDuration: 0.0)
                    audioService.playAudio(playerType: .music)
                }

                break
            }
        }
    }
    
    func stopMusic() {
        audioService.stopAudio(playerType: .music)
    }
    
    func prefinish() {
        endMeditation()
        changeState(.prefinished)
    }
        
    func cancel() {
        endMeditation()
        
        changeState(.canceled)
        changeState(.none)
    }
    
    private func hasNextSection() -> Bool {
        return self.currentSectionNumber < self.sections.count - 1
    }
        
    func nextSection()  {
        if hasNextSection() {            
            self._currentSectionNumber += 1
            
            if self.currentSection.type == .timer {
                self._currentDurationSectionNumber += 1
            }
            
            self.delegate?.meditation(self, sectionChanged: self.currentSection)
        }
    }
            
    func skipSection() {
        // Only when we have a next section and the skip process is done we can skip the section
        if hasNextSection() && !hasSkippedCurrentSection {
            hasSkippedCurrentSection = true
            
            (currentSection as? MeditationSectionTimer)?.timer?.fire()
        }
    }
    
    private func executeSections() {
        if self.hasSkippedCurrentSection {
            self.hasSkippedCurrentSection = false
            nextSection()
            executeSections()
        }
        
        if !hasNextSection() || !isActive {
            prefinish()
        } else {
            (self.currentSection as? MeditationSectionAudio)?.audioService = self.audioService
            
            currentSection.execute(self) {
                self.nextSection()
                self.executeSections()
            }
        }
    }
    
    private func startSections() {
        executeSections()
    }
}
