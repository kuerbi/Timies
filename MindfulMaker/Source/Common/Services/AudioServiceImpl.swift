//
//  AudioServiceImpl.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

import Foundation
import AVFoundation
import UIKit

final class AudioServiceImpl: AudioService {
    var data: [Sound] = []
    
    static var fadeDuration: TimeInterval = 2

    var preloadList: Set<String> = Set()
    var players: [String: AVAudioPlayer?] = [:]
    var audioRepository: AudioRepository?
    
    internal var allHasStopped = false
    
    deinit {
        for key in players.keys {
            players[key] = nil
        }
    }

    func stopAll() {
        players.forEach { key, player in
            player?.stop()
        }
        
        allHasStopped = true
    }
    
    func pauseAll() {
        players.forEach { key, player in
            player?.pause()
        }
    }
    
    func deleteAll() {
        assert(allHasStopped == true)
        
        for key in players.keys {
            players[key] = nil
        }
    }
    
    func load(sound: Sound?) {
        guard let sound = sound else { return  }
        guard !preloadList.contains(sound.filename) else { return }
        
        guard let url = Bundle.main.url(forResource: sound.filename, withExtension: "mp3") else {
            print("Audio file not found")
            return
        }
        
        do {
            var audioPlayer: AVAudioPlayer?
            
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            
            preloadList.insert(sound.filename)
            
            if !(sound is SoundBowl) {
                audioPlayer?.numberOfLoops = -1
            }
            
            players[sound.filename] = audioPlayer
        } catch {
            print("Error loadAudio \(error)")
        }
    }
    
    func play(sound: Sound?) {
        guard let sound = sound else { return }
        guard let player = players[sound.filename] else { return }
        
        if !sound.filename.isEmpty {
            player?.play()
        } else {
            player?.stop()
        }
    }
    
    func stop(sound: Sound?) {
        guard let sound = sound else { return }
        guard let player = players[sound.filename] else { return }

        player?.stop()
        player?.currentTime = 0
    }
    
    func getPlayerFor(sound: Sound?) -> AVAudioPlayer? {
        guard let sound = sound else { return nil }
        guard let player = players[sound.filename] else { return nil }

        return player
    }
    
    
    func loadSound(ressource: String?, playerType: AudioPlayerType, isLocal: Bool = true) {
        guard let ressource = ressource else { return }
        
        let path = audioRepository?.getAudioFilenameFor(name: ressource)
        
        guard let url = Bundle.main.url(forResource: path, withExtension: "mp3") else {
            print("Audio file not found")
            return
        }
        
        do {
            var audioPlayer: AVAudioPlayer?
            
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            
            preloadList.insert(ressource)
            
            if playerType == .music || playerType == .previewMusic {
                audioPlayer?.numberOfLoops = -1
            }
            
            players[playerType.rawValue] = audioPlayer
        } catch {
            print("Error loadAudio \(error)")
        }
    }
    
    func audioPreloaded(ressource: String) -> Bool {
        return preloadList.contains(ressource)
    }
    
    func playSound(playerType: AudioPlayerType, useFade: Bool? = nil) {
        guard let player = players[playerType.rawValue] else { return }
        
        player?.play()
        
        if let useFade = useFade {
            if useFade {
                player?.volume = 0.0
                
                // Allmähliches Erhöhen der Lautstärke
                Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { timer in
                    if let player = player {
                        if player.volume < 1.0 {
                            player.volume += 0.01
                        } else {
                            timer.invalidate()
                        }
                    }
                }
            }
        }
    }
    
    func setVolume(_ volume: Float, playerType: AudioPlayerType, fadeDuration: TimeInterval = AudioServiceImpl.fadeDuration) {
        guard let player = players[playerType.rawValue] else { return }

        player?.setVolume(volume, fadeDuration: fadeDuration)
    }
    
    func stopAudio(playerType: AudioPlayerType) {
        guard let player = players[playerType.rawValue] else { return }
        
        player?.stop()
    }
    
    func pause(playerType: AudioPlayerType) {
        guard let player = players[playerType.rawValue] else { return }

        player?.pause()
    }
    
    
    func setVolumeForAll(_ volume: Float) {
        players.forEach { key, player in
            player?.setVolume(volume, fadeDuration: Self.fadeDuration)
        }
    }
    
    func playAllAudios() {
        players.forEach { key, player in
            player?.play()
        }
    }
    
    func playAllBackgrounds() {
        players.forEach { key, player in
            if player?.numberOfLoops == -1 {
                player?.play()
            }
        }
    }
    
    
    func setCorrectVolumeForAll() {
        // TODO: Depending on what types are played the volume is different. For Example: if we have guide + music at the same time. the music volume is less than 1
        setVolume(1.0, playerType: .music)
        setVolume(1.0, playerType: .sound)
    }
    
    func endMeditation() {
        setVolume(0.0, playerType: .music, fadeDuration: 2)
        
        Timer.scheduledTimer(withTimeInterval: 2.0, repeats: false) { Timer in
            self.stopAudio(playerType: .music)
        }
        
       // stopAll()
    }
    
    func load() {
       // data = audioRepository.getSounds()
    }
    
}
