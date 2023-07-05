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
    
    internal var soundAudioPlayer: AVAudioPlayer?
    internal var musicAudioPlayer: AVAudioPlayer?
    internal var previewMusicAudioPlayer: AVAudioPlayer?
    internal var affirmationAudioPlayer: AVAudioPlayer?
    internal var guideAudioPlayer: AVAudioPlayer?
    internal var allHasStopped = false
    
    func stopAll() {
        previewMusicAudioPlayer?.stop()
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
    
    internal func setAudioPlayerForType(playerType: AudioPlayerType, _ audioPlayer: AVAudioPlayer?) {
        switch playerType {
            case .sound:
                soundAudioPlayer = audioPlayer
            case .music:
                musicAudioPlayer = audioPlayer
            case .affirmation:
                affirmationAudioPlayer = audioPlayer
            case .guide:
                guideAudioPlayer = audioPlayer
            case .previewMusic:
                previewMusicAudioPlayer = audioPlayer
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
                
                setAudioPlayerForType(playerType: playerType, audioPlayer)
            } else {
                print("Error in loadAudio maybe the path: \(path) is incorrect")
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
            case .affirmation:
                affirmationAudioPlayer?.play()
            case .guide:
                guideAudioPlayer?.play()
            case .previewMusic:
                previewMusicAudioPlayer?.play()
        }
    }
    
    func setVolume(_ volume: Float, playerType: AudioPlayerType, fadeDuration: TimeInterval = AudioServiceImpl.fadeDuration) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.setVolume(volume, fadeDuration: fadeDuration)
            case .music:
                musicAudioPlayer?.setVolume(volume, fadeDuration: fadeDuration)
            case .affirmation:
                affirmationAudioPlayer?.setVolume(volume, fadeDuration: fadeDuration)
            case .guide:
                guideAudioPlayer?.setVolume(volume, fadeDuration: fadeDuration)
            case .previewMusic:
                previewMusicAudioPlayer?.setVolume(volume, fadeDuration: fadeDuration)
        }
    }
    
    func stopAudio(playerType: AudioPlayerType) {
        switch playerType {
            case .sound:
                soundAudioPlayer?.stop()
            case .music:
                musicAudioPlayer?.stop()
            case .affirmation:
                affirmationAudioPlayer?.stop()
            case .guide:
                guideAudioPlayer?.stop()
            case .previewMusic:
                previewMusicAudioPlayer?.stop()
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
            case .previewMusic:
                previewMusicAudioPlayer?.pause()
        }
    }
    
    
    func setVolumeForAll(_ volume: Float) {
        soundAudioPlayer?.setVolume(volume, fadeDuration: Self.fadeDuration)
        musicAudioPlayer?.setVolume(volume, fadeDuration: Self.fadeDuration)
        affirmationAudioPlayer?.setVolume(volume, fadeDuration: Self.fadeDuration)
        guideAudioPlayer?.setVolume(volume, fadeDuration: Self.fadeDuration)
    }
    
    func playAllAudios() {
        soundAudioPlayer?.play()
        musicAudioPlayer?.play()
        affirmationAudioPlayer?.play()
        guideAudioPlayer?.play()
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
