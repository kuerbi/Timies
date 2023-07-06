//
//  MeditationServiceImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

import Foundation
import AVFoundation
import RealmSwift
import SwinjectStoryboard

final class MeditationServiceImpl: MeditationService {
    let container = SwinjectStoryboard.defaultContainer
    
    var meditationHasChanges: Bool {
        return meditation != copyOfMeditation
    }
    
    var delegate: MeditationServiceDelegate?
    
    var copyOfMeditation: Meditation = Meditation.empty()
    
    var repository: MeditationRepository!

    private var _isActive: Bool = false
    private var _currentSectionNumber: Int = 0
    private var _currentDurationSectionNumber: Int = 0
    
    var hasSkippedCurrentSection = false
    
    var meditation: Meditation = Meditation.empty() {
        didSet {
            cachedLastDurationSectionNumber = nil
        }
    }
    
    var totalDuration: Int = 0
    
    private var startDate: Date?
    private var endDate: Date?
    
    var audioService: AudioService
    
    var isInterrupted: Bool = false
        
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
        return meditation.sections[currentSectionNumber]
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
    
    required init(meditation: Meditation, audioService: AudioService, repository: MeditationRepository) {
        self.meditation = meditation
        self.audioService = audioService
        self.repository = repository
    }
        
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
        let sections = meditation.sections
        
        if let cachedLastDurationSectionNumber = cachedLastDurationSectionNumber {
            return cachedLastDurationSectionNumber
        } else {
            var c = 0
            
            for section in sections {
                if (section.type == .timer || section.type == .pause) {
                    c += 1
                }
            }
            
            cachedLastDurationSectionNumber = c - 1
            
            return cachedLastDurationSectionNumber!
        }
    }
    
    func interrupted() {
        pause()
        isInterrupted = true
    }
    
    func start() {
        guard meditation.id != "0" else {
            fatalError("Please set meditation first")
        }
        
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
        
        // TODO:
        // audioService.loadAll()
        
        _isActive = true
        isInterrupted = false
        _currentSectionNumber = 0
        _currentDurationSectionNumber = 0
        totalDuration = 0
        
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
        audioService.endMeditation()
        
        for section in meditation.sections {
            section.command.clean()
        }
        
        _isActive = false
    }
    
    
    func finish(withMood mood: Mood) {
        // Save Session
        let sessionRepository = MeditationSessionRepositoryImpl()
        
        let session = MeditationSession(
            meditationId: self.meditation.id,
            startDate: startDate!,
            duration: totalDuration,
            mood: mood,
            endDate: Date()
        )
        
        sessionRepository.save(meditationSession: session)
        
        audioService.setVolumeForAll(0)

        changeState(.finished)
    }
    
    func playPreviewMusic() {
        for section in meditation.sections {
            if (section.type == .music) {
                DispatchQueue.global(qos: .userInteractive).async { [unowned self] in
                    audioService.loadAudio(path: section.path, playerType: .previewMusic, isLocal: section.source == .local)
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
        audioService.stopAudio(playerType: .previewInSection)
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
        return self.currentSectionNumber < meditation.sections.count - 1
    }
    
    func nextSection()  {
        if hasNextSection() {
            if currentSection.type == .timer || currentSection.type == .pause {
                _currentDurationSectionNumber += 1
            }
            
            _currentSectionNumber += 1
            
            delegate?.meditationService(self, sectionChanged: self.currentSection)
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
        
        var audioCommand = (self.currentSection.command as? MeditationSectionCommandAudio)
        audioCommand?.audioService = self.audioService
                
        if !hasNextSection() || !isActive {
            currentSection.command.execute(self) {
                self.prefinish()
            }
        } else {
            currentSection.command.execute(self) {
                self.nextSection()
                self.executeSections()
            }
        }
    }
    
    private func startSections() {
        executeSections()
    }
    
    func delete(section: MeditationSection) {
        meditation.sections.removeAll { s in
            s.id == section.id
        }
    }
    
    func makeCopyOfMeditation() {
        copyOfMeditation = meditation.copy() as! Meditation
    }
    
    func resetMeditation() {
        meditation = copyOfMeditation
    }
    
    func updateMeditation() {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        // only save when there are changes
        if meditation != copyOfMeditation {
            repository.update(meditation: meditation)
        }
    }
    
    func createMeditation() {
        repository.create(meditation: meditation)
    }

    func insertSectionAt(_ section: MeditationSection, at: Int) {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        meditation.sections.insert(section, at: at)
    }
    
    func updateSectionAt(_ section: MeditationSection, at: Int) {
        guard meditation.isNotEmpty() else {
            fatalError("Meditation must not be empty")
        }
        
        meditation.sections[at] = section
    }
    
    func archiveMeditation() {
        repository.archive(meditation: meditation, true)
    }
}
