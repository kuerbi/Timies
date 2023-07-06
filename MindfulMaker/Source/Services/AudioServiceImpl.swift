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
    internal static var fadeDuration: TimeInterval = 2
    
    var players: [String: AVAudioPlayer?] = [:]
    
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
    
    func loadAudio(path: String?, playerType: AudioPlayerType, isLocal: Bool = true) {
        guard let path = path else { return }
        
        do {
            if let audioData = NSDataAsset(name: path)?.data {
                var audioPlayer: AVAudioPlayer?
                
                audioPlayer = try AVAudioPlayer(data: audioData)
                audioPlayer?.prepareToPlay()
                
                if playerType == .music || playerType == .previewMusic {
                    audioPlayer?.numberOfLoops = -1
                }
                
                players[playerType.rawValue] = audioPlayer
            } else {
                print("Error in loadAudio maybe the path: \(path) is incorrect")
            }
        } catch {
            print("Error loadAudio \(error)")
        }
    }
    
    func playAudio(playerType: AudioPlayerType) {
        guard let player = players[playerType.rawValue] else { return }

        player?.play()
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
    
    func setCorrectVolumeForAll() {
        // TODO: Depending on what types are played the volume is different. For Example: if we have guide + music at the same time. the music volume is less than 1
        setVolume(1.0, playerType: .music)
        setVolume(1.0, playerType: .sound)
    }
    
    func endMeditation() {
        setVolume(0.0, playerType: .music, fadeDuration: 5)
    }
}
