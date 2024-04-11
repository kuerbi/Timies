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
        
    var currentSection: MeditationSection {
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
        var section = currentSection
        
        var c = 0
        
        while (section.type != .timer || c < meditation.sections.count) {
            section = meditation.sections[(currentSectionNumber + c) % meditation.sections.count]
            c+=1;
        }
        
        return section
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
        
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
        
        // TODO:
        // audioService.loadAll()
        
        isActive = true
        isInterrupted = false
        currentSectionNumber = 0
        currentDurationSectionNumber = 0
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
            
            changeState(.resume)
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
        
        isActive = false
    }
    
    
    func finish(withMood mood: Mood) {
        print(#function)
        // Save Session
        let sessionRepository = container.resolve(MeditationSessionRepository.self)!
        
        let session = MeditationSession(
            meditationId: self.meditation.id,
            name: self.meditation.title,
            startDate: startDate!,
            duration: totalDuration,
            mood: mood,
            endDate: Date()
        )
        
        sessionRepository.save(meditationSession: session)
        
        audioService.stopAll()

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
    
    func prefinish() {
        print(#function)
        endMeditation()
        changeState(.prefinished)
    }
        
    func cancel() {
        endMeditation()
        
        changeState(.canceled)
        changeState(.none)
        
        audioService.stopAll()
    }
    
    private func hasNextSection() -> Bool {
        return self.currentSectionNumber < meditation.sections.count - 1
    }
    
    func nextSection()  {
        if hasNextSection() {
            if currentSection.type == .timer || currentSection.type == .pause {
                currentDurationSectionNumber += 1
            }
            
            currentSectionNumber += 1
            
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
        
        let audioCommand = (self.currentSection.command as? MeditationSectionCommandAudio)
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
        copyOfMeditation = meditation.copy()
    }
    
    func resetMeditation() {
        meditation = copyOfMeditation
    }
    
    func updateMeditation() {
        print("updateMeditation")
        if meditation != copyOfMeditation {
            print("updateMeditation")
            repository.update(meditation: meditation)
        }
    }
    
    func createMeditation() {
        print("createMeditation")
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
