//
//  MeditationSectionMusic.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import SwinjectStoryboard

final class MeditationSectionCommandMusic: MeditationSectionCommandAudio {
    override func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        if section.path == "silent" {
            audioService?.stopAudio(playerType: .music)
        } else {
            audioService?.loadAudio(path: section.path, playerType: .music, isLocal: section.source == .local)
       
            audioService?.setCorrectVolumeForAll()
            audioService?.playAudio(playerType: .music)
        }
        
        completionHandler()
    }
}
