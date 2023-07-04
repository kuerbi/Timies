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
    // A sound, affirmation and guide is only play once
    case sound
    case affirmation
    case guide
    
    // music is playing endless
    case music
    case previewMusic
}

protocol AudioService: AnyObject {
    static var fadeDuration: TimeInterval  { get }
    
    var soundAudioPlayer: AVAudioPlayer? { get }
    var musicAudioPlayer: AVAudioPlayer?  { get }
    var previewMusicAudioPlayer: AVAudioPlayer?  { get }
    var affirmationAudioPlayer: AVAudioPlayer? { get }
    var guideAudioPlayer: AVAudioPlayer?  { get }
    var allHasStopped: Bool { get }
    
    func stopAll()
    func pauseAll()
    func deleteAll()
    func setAudioPlayerForType(playerType: AudioPlayerType, _ audioPlayer: AVAudioPlayer?)
    func loadAudio(path: String?, playerType: AudioPlayerType, isLocal: Bool)
    func playAudio(playerType: AudioPlayerType)
    
    func setVolume(_ volume: Float, playerType: AudioPlayerType, fadeDuration: TimeInterval)
    func stopAudio(playerType: AudioPlayerType)
    func pause(playerType: AudioPlayerType)
    func setVolumeForAll(_ volume: Float)
    func playAllAudios()
    func setCorrectVolumeForAll()
    func endMeditation()
}
