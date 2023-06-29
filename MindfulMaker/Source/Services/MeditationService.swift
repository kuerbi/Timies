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

    var delegate: MeditationServiceDelegate?
    
    private let repository = MeditationRepositoryImpl()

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
    
    private var meditation: Meditation?
    private var startDate: Date?
    private var endDate: Date?
    
    var audioService: AudioService = AudioService()
    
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
    
        delegate?.meditationService(self, oldState: lastState, newState: _state)
    }
    
    private var cachedLastDurationSectionNumber: Int?
    
    func lastDurationSectionNumber() -> Int {
        if let cachedLastDurationSectionNumber = cachedLastDurationSectionNumber {
            return cachedLastDurationSectionNumber
        } else {
            var c = 0
            
            for section in sections {
                if (section.type == .timer) {
                    c += 1
                }
            }
            
            cachedLastDurationSectionNumber = c - 2
            
            return cachedLastDurationSectionNumber!
        }
    }
    
    func loadMeditationFrom(selectedMeditation: Meditation?) {
        self.meditation = selectedMeditation
        
        title = meditation?.title ?? ""
        subtitle = meditation?.subtitle ?? ""
        
        if let selectedMeditation = selectedMeditation {
            self.sections = repository.getAllSections(meditation: selectedMeditation)
        } else {
            self.sections = []
        }
        
        // TODO: FIX THIS:
        self.sections.append(MeditationSection.empty())
    }
    
        
    func setSections(_ sections: [MeditationSection]) {
        self.sections = sections
        
        // we need to add a last section so that the previous section gets executed
        // self.sections.append(MeditationSectionTimer(duration: 0))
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
        
        self.delegate?.meditationService(self, sectionChanged: currentSection)
        
        resume()
    }
    
    func resume() {
        if state != .runs {
            audioService.playAllAudios()
            audioService.setCorrectVolumeForAll()
                        
            currentSection.command.pause()
            
            changeState(.runs)
            
            startSections()
        }
    }
            
    func pause() {
        audioService.pauseAll()
        
        currentSection.command.pause()

        changeState(.pause)
    }
    
    private func endMeditation() {
        audioService.setVolumeForAll(0)

        Timer.scheduledTimer(withTimeInterval: 2, repeats: false) { timer in
            self.audioService.stopAll()
            self.audioService.deleteAll()
        }
        
        for section in sections {
            section.command.clean()
        }
        
        _isActive = false
        _currentSectionNumber = 0
    }
    
    
    func finish(withMood mood: Mood) {
        // Save Session
        let sessionRepository = MeditationSessionRepositoryImpl()
        
        let session = MeditationSession(
            meditation: self.meditation!,
            startDate:
            startDate!,
            duration: totalDuration,
            mood: mood,
            endDate: Date()
        )
        
        sessionRepository.save(meditationSession: session)
        
        audioService.setVolumeForAll(0)

        changeState(.finished)
    }
    
    func playPreviewMusic() {
        for section in sections {
            if (section.type == .music) {
                DispatchQueue.global(qos: .userInteractive).async { [unowned self] in
                    audioService.loadAudio(path: section.path, playerType: .previewMusic)
                    audioService.setVolume(0.25, playerType: .previewMusic, fadeDuration: 0.0)
                    audioService.playAudio(playerType: .previewMusic)
                }

                break
            }
        }
    }
    
    func stopMusic() {
        audioService.stopAudio(playerType: .music)
    }
    
    func stopPreviewMusic() {
        audioService.stopAudio(playerType: .previewMusic)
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
            
            self.delegate?.meditationService(self, sectionChanged: self.currentSection)
        }
    }
            
    func skipSection() {
        // Only when we have a next section and the skip process is done we can skip the section
        if hasNextSection() && !hasSkippedCurrentSection {
            hasSkippedCurrentSection = true
            
            (currentSection.command as? MeditationSectionCommandTimer)?.timer?.fire()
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
            var audioCommand = (self.currentSection.command as? MeditationSectionCommandAudio)
            audioCommand?.audioService = self.audioService
            
            currentSection.command.execute(self) {
                self.nextSection()
                self.executeSections()
            }
        }
    }
    
    private func startSections() {
        executeSections()
    }
}
