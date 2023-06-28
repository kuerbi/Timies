//
//  MeditationSectionMusic.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationSectionMusic: MeditationSectionAudio {
    let description: String = "Play Music"
    
    var value: String {
        return path
    }
    
    let type: SectionType = .music
    
    var path: String
    
    var audioService: AudioService?
    
    init(path: String) {
        self.path = path
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        audioService?.loadAudio(path: path, playerType: .music)
        audioService?.setCorrectVolumeForAll()
        audioService?.playAudio(playerType: .music)
        completionHandler()
    }
    
    func pause() {
        
    }
    
    func resume() {
        
    }
    
    func clean() {
        
    }
}
