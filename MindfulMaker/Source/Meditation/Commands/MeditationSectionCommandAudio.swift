//
//  MeditationSectionCommandAudio.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.07.23.
//

import Foundation
import SwinjectStoryboard

class MeditationSectionCommandAudio: MeditationSectionCommand {
    let container = SwinjectStoryboard.defaultContainer

    var section: MeditationSection
    var audioService: AudioService?
    
    init(section: MeditationSection) {
        self.section = section
    }

    func execute(_ meditationService: MeditationService, completionHandler: @escaping () -> Void) {
        
    }
    
    func preload() {
        audioService = container.resolve(AudioService.self)
        audioService?.loadSound(ressource: section.ressource, playerType: .previewInSection, isLocal: section.source == .local)
    }
    
    func executePreview() {
        audioService = container.resolve(AudioService.self)
        
        if section.ressource == "Silence" {
            audioService?.stopAudio(playerType: .previewInSection)
        } else {
            audioService?.loadSound(ressource: section.ressource, playerType: .previewInSection, isLocal: section.source == .local)
            audioService?.stopAudio(playerType: .previewInSection)
            audioService?.playSound(playerType: .previewInSection, useFade: false)
        }
    }
    
    func stopPreview() {
        if audioService == nil {
            audioService = container.resolve(AudioService.self)
        }
        
        audioService?.stopAudio(playerType: .previewInSection)
    }
    
    func pause() {
        
    }
    
    func resume() {
        
    }
    
    func clean() {
        
    }
}

