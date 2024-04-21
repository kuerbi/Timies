//
//  SoundBowlSoundService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation

class SoundBowlSoundService: SoundService<SoundBowl> {
    override func loadData() {
        // TODO: Dies sollte später aus dem SoundBowlRepository kommen
        data = [
            SoundBowl(displayName: "Zen Gong", filename: "zen-gong-199844"),
            SoundBowl(displayName: "Chakra Bell 1", filename: "deep-meditation-bell-hit-root-chakra-1-174455"),
            SoundBowl(displayName: "Chakra Bell 2", filename: "deep-meditation-bell-hit-sacral-chakra-2-186968"),
        ]
    }
}
