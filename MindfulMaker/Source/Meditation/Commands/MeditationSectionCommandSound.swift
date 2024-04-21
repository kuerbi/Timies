//
//  MeditationSectionSound.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import SwinjectStoryboard

final class MeditationSectionCommandSound: MeditationSectionCommandAudio {        
    private var hasPlayed = false
    
    override func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
            audioService?.loadSound(ressource: section.ressource, playerType: .sound, isLocal: section.source == .local)
            audioService?.setCorrectVolumeForAll()
            audioService?.playSound(playerType: .sound, useFade: false)
            completionHandler()
    }
}
