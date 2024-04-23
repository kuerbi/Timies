//
//  MusicSoundService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation

class MusicSoundService: DataService {
    typealias Data = SoundMusic
    
    var data: [SoundMusic]?
    
    func load() {
        // TODO: Dies sollte später aus MusicRepository kommen
        data = [
            SoundMusic(displayName: "Silence", filename: ""),
            SoundMusic(displayName: "Deep Meditation", filename: "deep-meditation-192828"),
            SoundMusic(displayName: "Rainy Day", filename: "rainy-day-in-town-with-birds-singing-194011"),
            SoundMusic(displayName: "Perfect Beauty", filename: "perfect-beauty-191271"),
            SoundMusic(displayName: "Please Calm", filename: "please-calm-my-mind-125566"),
        ]
    }
    
    func create(data: SoundMusic) {
        
    }
    
    func update(data: SoundMusic) {
        
    }
    
    func delete(data: SoundMusic) {
        
    }
}
