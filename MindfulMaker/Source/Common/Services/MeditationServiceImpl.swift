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

class MeditationServiceImpl: MeditationService {
    var repository: MeditationRepository!

    let container = SwinjectStoryboard.defaultContainer
    
    var meditationHasChanges: Bool {
        return meditation != copyOfMeditation
    }
    
    var delegate: MeditationServiceDelegate?
    
    var copyOfMeditation: Meditation = Meditation.empty()

    internal var isActive: Bool = false
    internal var currentSectionNumber: Int = 0
    internal var currentDurationSectionNumber: Int = 0
    internal var state: MeditationState = .none
    internal var meditationSession: MeditationSession?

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
    
    var pauseCounter: Int = 0
    
    var endedEarly: Bool = false
        
    var currentSection: MeditationSection? {
        if meditation.sections.isEmpty {
            print("currentSection: NO SECTIONS")
            return nil
        }
        
        return meditation.sections[currentSectionNumber]
    }
    
        
    required init(audioService: AudioService, repository: MeditationRepository) {
        self.audioService = audioService
        self.repository = repository
    }
        
    deinit {
        audioService.stopAll()
        audioService.deleteAll()
    }
    
    func currentTimerSection() -> MeditationSection {
        if var section = currentSection {
            var c = 0
            
            while (section.type != .timer || c < meditation.sections.count) {
                section = meditation.sections[(currentSectionNumber + c) % meditation.sections.count]
                c+=1;
            }
            
            return section
        }
        
        return MeditationSection.empty()
    }
    
    func changeState(_ meditationState: MeditationState) {
        let lastState = state
        state = meditationState
    
        delegate?.meditationService(self, oldState: lastState, newState: state)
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
        
        pauseCounter = 0
        totalDuration = 0
        endedEarly = false
        
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
        
        isActive = true
        
        startDate = Date()
        
        // Create Session
        let sessionRepository = container.resolve(SessionRepository.self)!
                
        meditationSession = MeditationSession(
            meditationId: meditation.id,
            name: meditation.title,
            startDate: startDate!,
            endDate: Date(),
            duration: 10,
            mood: .unknown,
            notes: []
        )
                
        sessionRepository.save(meditationSession: meditationSession)
        
        changeState(.started)
        
        if let currentSection = currentSection {
            self.delegate?.meditationService(self, sectionChanged: currentSection)
        }
        
        
        resume()
    }
    
    func resume() {
        if state != .runs {
            audioService.playAllAudios()
            audioService.setCorrectVolumeForAll()
                        
            currentSection?.command.pause()
            
            changeState(.resume)
            changeState(.runs)
            
            startSections()
        }
    }
            
    func pause() {
        audioService.pauseAll()
        
        currentSection?.command.pause()
        
        pauseCounter += 1

        changeState(.pause)
    }
    
    private func endMeditation() {
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
                  
        for section in meditation.sections {
            section.command.clean()
        }
    }
    
    
    func finish(withMood mood: Mood) {
        // Update Session
        let sessionRepository = container.resolve(SessionRepository.self)!
        
        meditationSession?.mood = mood
        meditationSession?.duration = totalDuration
    
        sessionRepository.update(meditationSession: meditationSession)
        
        audioService.stopAll()
        
        // Reset Values
        totalDuration = 0
        isActive = false
        isInterrupted = false
        currentSectionNumber = 0
        currentDurationSectionNumber = 0

        changeState(.finished)
    }
    
    func playPreviewMusic() {        
        for section in meditation.sections {
            if (section.type == .music) {
                DispatchQueue.global(qos: .userInteractive).async { [unowned self] in
                    audioService.loadAudio(ressource: section.ressource, playerType: .previewMusic, isLocal: section.source == .local)
                    audioService.setVolume(1.0, playerType: .previewMusic, fadeDuration: 0.0)
                    audioService.playAudio(playerType: .previewMusic, useFade: false)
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
    
    func prefinish(endedEarly: Bool = false) {
        self.endedEarly = endedEarly

        endMeditation()
        
        meditationSession?.endDate = Date()
        
        changeState(.prefinished)
    }
        
    func cancel() {
        endMeditation()
        
        if let meditationSession = meditationSession {
            let sessionRepository = container.resolve(SessionRepository.self)!
            sessionRepository.delete(byId: meditationSession.id)
        }
        
        audioService.stopAll()
        totalDuration = 0
        isActive = false
        isInterrupted = false
        currentSectionNumber = 0
        currentDurationSectionNumber = 0
        
        changeState(.canceled)
        changeState(.none)
    }
    
    private func hasNextSection() -> Bool {
        return self.currentSectionNumber < meditation.sections.count - 1
    }
    
    func nextSection()  {
        if hasNextSection() {
            if let currentSection = currentSection {
                if currentSection.type == .timer || currentSection.type == .pause {
                    currentDurationSectionNumber += 1
                }
                
                currentSectionNumber += 1
                // TODO: ??
                delegate?.meditationService(self, sectionChanged: currentSection)
            }
        }
    }
            
    func skipSection() {
        // Only when we have a next section and the skip process is done we can skip the section
        if hasNextSection() && !hasSkippedCurrentSection {
            hasSkippedCurrentSection = true
            
            (currentSection?.command as? MeditationSectionCommandTimer)?.timer?.fire()
        }
    }
    
    private func executeSections() {
        if self.hasSkippedCurrentSection {
            self.hasSkippedCurrentSection = false
            nextSection()
            executeSections()
        }
        
        let audioCommand = (self.currentSection?.command as? MeditationSectionCommandAudio)
        audioCommand?.audioService = self.audioService
                
        if !hasNextSection() || !isActive {
            currentSection?.command.execute(self) {
                self.prefinish(endedEarly: false)
            }
        } else {
            currentSection?.command.execute(self) {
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
        copyOfMeditation = meditation.copy()
    }
    
    func resetMeditation() {
        meditation = copyOfMeditation
    }
    
    func updateMeditation() {
        if meditation != copyOfMeditation {
            repository.update(meditation: meditation)
        }
    }
    
    func createMeditation() {
        repository.create(meditation: meditation)
    }

    func insertSectionAt(_ section: MeditationSection, at: Int) {
        meditation.sections.insert(section, at: at)
    }
    
    func updateSectionAt(_ section: MeditationSection, at: Int) {
        meditation.sections[at] = section
    }
    
    func archiveMeditation() {
        repository.archive(meditation: meditation, true)
    }
}
