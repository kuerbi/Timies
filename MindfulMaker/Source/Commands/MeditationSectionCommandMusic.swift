//
//  MeditationSectionMusic.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

final class MeditationSectionCommandMusic: MeditationSectionCommandAudio {
    var section: MeditationSection
    var audioService: AudioService?
    
    init(section: MeditationSection) {
        self.section = section
    }

    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        if section.path == "silent" {
            audioService?.stopAudio(playerType: .music)
        } else {
            audioService?.loadAudio(path: section.path, playerType: .music, isLocal: section.source == .local)
       
            audioService?.setCorrectVolumeForAll()
            audioService?.playAudio(playerType: .music)
        }
        

        completionHandler()
    }
    
    func pause() {
        
    }
    
    func resume() {
        
    }
    
    func clean() {
        
    }
}
