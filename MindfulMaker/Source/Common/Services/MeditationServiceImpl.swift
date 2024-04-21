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
    var currentTimeLeft: Int = 0
    
    var totalTimeLeft: Int = 0
    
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
    
    var meditationDuration: Int = 0
    var totalMeditationDuration: Int = 0
    
    // The total time for the medition from every section
    var totalMeditationTimePassed: Int = 0
    
    public private(set) var startDate: Date?
    public private(set) var endDate: Date?
    
    var audioService: AudioService
    var summaryService: SummaryService
    
    var isInterrupted: Bool = false
    
    var pauseCounter: Int = 0
    
    var endedEarly: Bool = false
                
    required init(audioService: AudioService, summaryService: SummaryService, repository: MeditationRepository) {
        self.audioService = audioService
        self.summaryService = summaryService
        self.repository = repository
    }
        
    deinit {
        audioService.stopAll()
        audioService.deleteAll()
    }
    
    func currentTimerSection() -> MeditationSection {
        var section = meditation.sections[currentSectionNumber]
        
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
    
    func prestart() {
        totalMeditationDuration = 0
        totalMeditationTimePassed = 0
        currentSectionNumber = 0
        
        for section in self.meditation.sections {
            if (section.type == .timer) {
                totalMeditationDuration += section.duration
            }
        }
        
        totalTimeLeft = totalMeditationDuration
        currentTimeLeft = currentTimerSection().duration
        
        pauseCounter = 0
        meditationDuration = 0
        endedEarly = false
        isActive = true
        
        // Stop Audio
        audioService.stopAll()
        audioService.deleteAll()
        
        startDate = Date()
        
        // Create Session
        let sessionRepository = container.resolve(SessionRepository.self)!
        
        meditationSession = MeditationSession(
            meditationId: meditation.id,
            name: meditation.title,
            startDate: startDate!,
            endDate: Date(),
            duration: 10,
            mood: 0,
            notes: [],
            numPaused: summaryService.numPaused(),
            canceled: false,
            canceledReason: nil
        )
        
        sessionRepository.save(meditationSession: meditationSession)
    }
    
    func start() {
        guard meditation.id != "0" else {
            fatalError("Please set meditation first")
        }
        
        changeState(.started)
        
        if !meditation.sections.isEmpty {
            self.delegate?.meditationService(self, sectionChanged: meditation.sections[0])
        }

        resume()
    }
    
    func resume() {
        if state != .runs {
            audioService.playAllBackgrounds()
            audioService.setCorrectVolumeForAll()
            
            meditation.sections[currentSectionNumber].command.pause()
            
            changeState(.resume)
            changeState(.runs)
            
            startSections()
        }
    }
            
    func pause() {
        audioService.pauseAll()
        
        meditation.sections[currentSectionNumber].command.pause()
        
        pauseCounter += 1

        changeState(.pause)
    }
    
    private func endMeditation() {
        for section in meditation.sections {
            section.command.clean()
        }
    }
    
    
    func finish(withMood mood: Mood2) {
        // Update Session
        let sessionRepository = container.resolve(SessionRepository.self)!
        
        meditationSession?.mood = mood.id
        meditationSession?.duration = meditationDuration
        meditationSession?.canceled = endedEarly
        meditationSession?.numPaused = summaryService.numPaused()
    
        sessionRepository.update(meditationSession: meditationSession)
        
        audioService.stopAll()
        
        // Reset Values
        meditationDuration = 0
        totalMeditationDuration = 0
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
                    audioService.loadSound(ressource: section.ressource, playerType: .previewMusic, isLocal: section.source == .local)
                    audioService.setVolume(1.0, playerType: .previewMusic, fadeDuration: 0.0)
                    audioService.playSound(playerType: .previewMusic, useFade: false)
                }
                break
            }
        }
    }
    
    func preloadNextAudioSection() {
        let sections = meditation.sections
                
        for i in currentSectionNumber...sections.count - 1 {
            if let cmd = (sections[i].command as? MeditationSectionCommandAudio) {
                cmd.preload()
                break
            }
        }
    }
    
    func preloadAllAudioSections() {
        let sections = meditation.sections
        let numSections = sections.count - 1
                
        for i in 0...numSections {
            if let cmd = (sections[i].command as? MeditationSectionCommandAudio) {
                cmd.preload()
            }
        }
    }
    
    func hasLoads() -> Bool {
        let sections = meditation.sections
        let numSections = sections.count - 1
        var r = false
        
        let audioService = container.resolve(AudioService.self)!
        
        for i in 0...numSections {
            if let cmd = (sections[i].command as? MeditationSectionCommandAudio) {
                if (!audioService.audioPreloaded(ressource: cmd.section.ressource)) {
                    r = true
                    break
                }
            }
        }
        
        return r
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
        
        if var meditationSession = meditationSession {
            let sessionRepository = container.resolve(SessionRepository.self)!
            
            meditationSession.canceled = true
            meditationSession.canceledReason = ""
           
            // sessionRepository.update(meditationSession: meditationSession)
           sessionRepository.delete(byId: meditationSession.id)
        }
        
        audioService.stopAll()
        meditationDuration = 0
        isActive = false
        isInterrupted = false
        currentSectionNumber = 0
        currentDurationSectionNumber = 0
        
        changeState(.canceled)
        changeState(.none)
    }
    
    private func hasNextSection() -> Bool {
        return self.currentSectionNumber + 1 < meditation.sections.count
    }
    
    func nextSection()  {
        if hasNextSection() {
            var currentSection = meditation.sections[currentSectionNumber]
            
            if currentSection.type == .timer || currentSection.type == .pause {
                currentDurationSectionNumber += 1
            }
            
            currentSectionNumber += 1
            
            currentSection = meditation.sections[currentSectionNumber]
        
            delegate?.meditationService(self, sectionChanged: currentSection)
        
        }
    }
            
    func skipSection() {
        let currentSection = meditation.sections[currentSectionNumber]
        
        // Only when we have a next section and the skip process is done we can skip the section
        if hasNextSection() && !hasSkippedCurrentSection {
            hasSkippedCurrentSection = true
            
            let command =  (currentSection.command as? MeditationSectionCommandTimer)
            
            // Skip Meditation Time
            totalMeditationTimePassed += currentSection.duration - totalMeditationTimePassed
            
            command?.timer?.fire()
        }
    }
    
    private func executeSections() {
        if hasSkippedCurrentSection {
            nextSection()
            executeSections()
            hasSkippedCurrentSection = false
        }
        
        let currentSection = meditation.sections[currentSectionNumber]
        
        let audioCommand = (currentSection.command as? MeditationSectionCommandAudio)
        audioCommand?.audioService = self.audioService
        
        if !hasNextSection() || !isActive {
            currentSection.command.execute(self) {
                self.prefinish(endedEarly: false)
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
    
    func delete(section: MeditationSection?) {
        guard let section = section else { return }
        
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
    
    func createOrUpdateMeditation(update: Bool, completion: (Bool) -> Void) {
        let hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
        
        if !hasPremium && meditation.totalDuration > K.Features.maxMeditationDuration {
            completion(true)
            return
        }
        
        if (update) {
            updateMeditation()
        } else {
            createMeditation()
        }
        
        completion(false)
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
