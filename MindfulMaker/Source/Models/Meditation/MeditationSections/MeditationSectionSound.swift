//
//  MeditationSectionSound.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationSectionSound: MeditationSectionAudio {
    let description: String = "Play Sound"
    
    var value: String {
        return path
    }
    
    let type: SectionType = .sound
    
    var path: String
    
    var audioService: AudioService?
        
    init(path: String) {
        self.path = path
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        audioService?.loadAudio(path: path, playerType: .sound)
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
