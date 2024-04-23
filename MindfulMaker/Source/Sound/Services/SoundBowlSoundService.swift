//
//  SoundBowlSoundService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation

class SoundBowlSoundService: DataService {
    var data: [SoundBowl]?
    
    typealias Data = SoundBowl
    
    func load() {
        // TODO: Dies sollte später aus dem SoundBowlRepository kommen
        data = [
            SoundBowl(displayName: "Zen Gong", filename: "zen-gong-199844"),
            SoundBowl(displayName: "Chakra Bell 1", filename: "deep-meditation-bell-hit-root-chakra-1-174455"),
            SoundBowl(displayName: "Chakra Bell 2", filename: "deep-meditation-bell-hit-sacral-chakra-2-186968"),
            SoundBowl(displayName: "Chakra Bell 3", filename: "deep-meditation-bell-hit-solar-plexus-chakra-3-186969"),
            SoundBowl(displayName: "Chakra Bell 4", filename: "deep-meditation-bell-hit-heart-chakra-4-186970"),
            SoundBowl(displayName: "Gong", filename: "gong-106628"),
            SoundBowl(displayName: "Bowl", filename: "singing-bowl-low-and-loud-76401"),
        ]
    }
    
    func create(data: SoundBowl) {
        
    }
    
    func update(data: SoundBowl) {
        
    }
    
    func delete(data: SoundBowl) {
        
    }
}
