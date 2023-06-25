//
//  AudioService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import Foundation
import AVFoundation

enum AudioPlayerType: Int {
    case sound
    case music
    case affirmation
    case guide
}

class AudioService: NSObject, AVAudioPlayerDelegate {
    private static var fadeDuration: TimeInterval = 2
    
    private var soundAudioPlayer: AVAudioPlayer?
    private var musicAudioPlayer: AVAudioPlayer?
    private var affirmationAudioPlayer: AVAudioPlayer?
    private var guideAudioPlayer: AVAudioPlayer?
    
    private var finishedPlaying: [Bool] = [false, false, false, false]
    
    private var allHasStopped = false
    
    func stopAll() {
        soundAudioPlayer?.stop()
        musicAudioPlayer?.stop()
        affirmationAudioPlayer?.stop()
        guideAudioPlayer?.stop()
        
        allHasStopped = true
    }
    
    func pauseAll() {
        soundAudioPlayer?.pause()
        musicAudioPlayer?.pause()
        affirmationAudioPlayer?.pause()
        guideAudioPlayer?.pause()
    }
    
    func deleteAll() {
        assert(allHasStopped == true)
        
        soundAudioPlayer = nil
        musicAudioPlayer = nil
        affirmationAudioPlayer = nil
        guideAudioPlayer = nil
    }
    
    private func setAudioPlayerForType(playerType: AudioPlayerType, _ audioPlayer: AVAudioPlayer?) {
        switch playerType {
            case .sound:
                soundAudioPlayer = audioPlayer
            case .music:
                musicAudioPlayer = audioPlayer
            case .affirmation:
                affirmationAudioPlayer = audioPlayer
            case .guide:
                guideAudioPlayer = audioPlayer
        }
    }
    
    func loadAudio(path: String, playerType: AudioPlayerType, isLocal: Bool = true) {
        do {
            if let audioData = NSDataAsset(name: path)?.data {
                var audioPlayer: AVAudioPlayer?
                
                audioPlayer = try AVAudioPlayer(data: audioData)
                audioPlayer?.prepareToPlay()
                
                setAudioPlayerForType(playerType: playerType, audioPlayer)
            } else {
                print("Error in loadAudio Mayb the path: \(path) is incorrect")
            }
        } catch {
            print("Error loadAudio \(error)")
        }
    }
    
    func playAudio(playerType: AudioPlayerType) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.play()
            case .music:
                musicAudioPlayer?.play()
                musicAudioPlayer?.numberOfLoops = -1
            case .affirmation:
                affirmationAudioPlayer?.play()
            case .guide:
                guideAudioPlayer?.play()
        }
    }
    
    func setVolume(_ volume: Float, playerType: AudioPlayerType) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
            case .music:
                musicAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
            case .affirmation:
                affirmationAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
            case .guide:
                guideAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
        }
    }
    
    func stop(playerType: AudioPlayerType) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.stop()
            case .music:
                musicAudioPlayer?.stop()
            case .affirmation:
                affirmationAudioPlayer?.stop()
            case .guide:
                guideAudioPlayer?.stop()
        }
    }
    
    func pause(playerType: AudioPlayerType) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.pause()
            case .music:
                musicAudioPlayer?.pause()
            case .affirmation:
                affirmationAudioPlayer?.pause()
            case .guide:
                guideAudioPlayer?.pause()
        }
    }
    
    
    func setVolumeForAll(_ volume: Float) {
        soundAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
        musicAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
        affirmationAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
        guideAudioPlayer?.setVolume(volume, fadeDuration: AudioService.fadeDuration)
    }
    
    func playAllAudios() {
        soundAudioPlayer?.play()
        musicAudioPlayer?.play()
        affirmationAudioPlayer?.play()
        guideAudioPlayer?.play()
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if player == soundAudioPlayer {
            finishedPlaying[AudioPlayerType.sound.rawValue] = true
        } else if player == musicAudioPlayer {
            finishedPlaying[AudioPlayerType.music.rawValue] = true
        } else if player == affirmationAudioPlayer {
            finishedPlaying[AudioPlayerType.affirmation.rawValue] = true
        } else if player == guideAudioPlayer {
            finishedPlaying[AudioPlayerType.guide.rawValue] = true
        }
    }
    
    func setCorrectVolumeForAll() {
        // TODO: Depending on what types are played the volume is different. For Example: if we have guide + music at the same time. the music volume is less than 1
        
        setVolume(1.0, playerType: .music)
        setVolume(1.0, playerType: .sound)
    }
}
