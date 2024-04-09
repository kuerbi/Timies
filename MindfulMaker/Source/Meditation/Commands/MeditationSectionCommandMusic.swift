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
        if section.ressource == "Silence" {
            audioService?.stopAudio(playerType: .music)
        } else {
            audioService?.loadAudio(ressource: section.ressource, playerType: .music, isLocal: section.source == .local)
       
            audioService?.setCorrectVolumeForAll()
            audioService?.playAudio(playerType: .music, useFade: true)
        }
        
        completionHandler()
    }
}
