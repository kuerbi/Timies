//
//  MeditationSectionSound.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

final class MeditationSectionCommandSound: MeditationSectionCommandAudio {
    var section: MeditationSection
    var audioService: AudioService?
    
    init(section: MeditationSection) {
        self.section = section
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        audioService?.loadAudio(path: section.path, playerType: .sound, isLocal: section.source == .local)
        audioService?.setCorrectVolumeForAll()
        audioService?.playAudio(playerType: .sound)
        completionHandler()
    }
    
    func pause() {
        
    }
    
    func resume() {
        
    }
    
    func clean() {
        
    }
}
