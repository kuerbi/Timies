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
    
    func executePreview() {
        if audioService == nil {
            audioService = container.resolve(AudioService.self)
        }
        
        if section.path == "silent" {
            audioService?.stopAudio(playerType: .previewInSection)
        } else {
            audioService?.loadAudio(path: section.path, playerType: .previewInSection, isLocal: section.source == .local)
            audioService?.playAudio(playerType: .previewInSection)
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

