//
//  SoundRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import Foundation

protocol AudioRepository {
    func getSoundNames() -> [String]
    func getMusicNames() -> [String]

    func getAudioFilenameFor(name: String?) -> String?
    func getSounds() -> [Sound] 
}

@available(*, deprecated, renamed: "SoundRepository", message: "")
final class AudioRepositoryImpl: AudioRepository {
    let musics = [
        "Silence": [
            "filename": "",
        ],
        "Deep Meditation": [
            "filename": "deep-meditation-192828",
        ],
        "Rainy Day": [
            "filename": "rainy-day-in-town-with-birds-singing-194011"
        ],
        "Perfect Beauty": [
            "filename": "perfect-beauty-191271"
        ],
        "Please Calm": [
            "filename": "please-calm-my-mind-125566"
        ]
    ]
    
    let sounds = [
        "Zen Gong": [
            "filename": "zen-gong-199844",
            "author": "Alexander Jauk",
            "lizenz": "pixabay"
        ],
        "Chakra Bell 1": [
            "filename": "deep-meditation-bell-hit-root-chakra-1-174455",
            "author": "floraphonic",
            "lizenz": "pixabay"
        ],
        "Chakra Bell 2": [
            "filename": "deep-meditation-bell-hit-sacral-chakra-2-186968",
            "author": "floraphonic",
            "lizenz": "pixabay"
        ],
        "Chakra Bell 3": [
            "filename": "deep-meditation-bell-hit-solar-plexus-chakra-3-186969",
            "author": "floraphonic",
            "lizenz": "pixabay"
        ],
        "Chakra Bell 4": [
            "filename": "deep-meditation-bell-hit-heart-chakra-4-186970",
            "author": "floraphonic",
            "lizenz": "pixabay"
        ],
        "Gong": [
            "filename": "gong-106628",
            "author": "Pixabay",
            "lizenz": "pixabay"
        ],
        "Bowl": [
            "filename": "singing-bowl-low-and-loud-76401",
            "author": "Pixabay",
            "lizenz": "pixabay"
        ],
    ]
    
    func getMusicNames() -> [String] {
        var musicNames: [String] = []
        
        musics.forEach { (key: String, value: [String : String]) in
            musicNames.append(key)
        }
        
        return musicNames.sorted()
    }
    
    func getAudioFilenameFor(name: String?) -> String? {
        guard let name = name else { return nil }
        
        if let sound = sounds[name] {
            return sound["filename"]
        } else if let music = musics[name] {
            return music["filename"]
        }
        
        return nil
    }
    
    func getSoundNames() -> [String] {
        var soundsNames: [String] = []
        
        sounds.forEach { (key: String, value: [String : String]) in
            soundsNames.append(key)
        }
        
        return soundsNames.sorted()
    }
    
    func getSounds() -> [Sound] {
        return [
            Sound(displayName: "Sound A", filename: "someth", isLocal: true)
        ]
    }
}
