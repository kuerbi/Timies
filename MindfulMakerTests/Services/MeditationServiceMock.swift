//
//  MeditationServiceMock.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

import Foundation
import SwinjectStoryboard

// Nur zum ausprobieren
class MeditationServiceMock: MeditationService {
    let container = SwinjectStoryboard.defaultContainer
    
    var meditationHasChanges: Bool = false
    
    var audioService: AudioService
    
    required init(meditation: Meditation, audioService: AudioService, repository: MeditationRepository) {
        self.meditation = meditation
        self.audioService = audioService
        self.repository = repository
    }
    
    static var main: MeditationService!
    
    var repository: MeditationRepository!
    
    func delete(section: MeditationSection) {
        
    }
    
    func makeCopyOfMeditation() {
        
    }
    
    func resetMeditation() {
        
    }
    
    func updateMeditation() {
        
    }
    
    func createMeditation() {
        
    }
    
    func insertSectionAt(_ section: MeditationSection, at: Int) {
        
    }
    
    func updateSectionAt(_ section: MeditationSection, at: Int) {
        
    }
    
    var isInterrupted: Bool = false
    
    var meditation: Meditation = Meditation.empty()
    
    var delegate: MeditationServiceDelegate?
    
    var totalDuration: Int = 0
    
    var currentSectionNumber: Int = 0
    
    var currentDurationSectionNumber: Int = 0
    
    var currentSection: MeditationSection = MeditationSection.empty()
    
    var isActive: Bool = false
    
    var state: MeditationState = .none
    
    var hasSkippedCurrentSection: Bool = false
    
    func changeState(_ meditationState: MeditationState) {
        
    }
    
    func lastDurationSectionNumber() -> Int {
        return 0
    }
    
    func interrupted() {
        
    }
    
    func start() {
        
    }
    
    func resume() {
        
    }
    
    func pause() {
        
    }
    
    func finish(withMood mood: Mood) {
        
    }
    
    func playPreviewMusic() {
        
    }
    
    func stopMusic() {
        
    }
    
    func stopPreviewMusic() {
        
    }
    
    func prefinish() {
        
    }
    
    func cancel() {
        
    }
    
    func nextSection() {
        
    }
    
    func skipSection() {
        
    }
    
    func archiveMeditation() {
        repository.archive(meditation: meditation, true)
    }
}
