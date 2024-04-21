//
//  AudioService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import Foundation
import AVFoundation

enum AudioPlayerType: String {
    // A sound, affirmation and guide is only play once
    case sound
    case affirmation
    case guide
    
    // music is playing endless
    case music
    case previewMusic
    
    // This is the player for when we tap in the sectionpreviewcell
    case previewInSection
    
    case none
}

protocol AudioService: AnyObject {
    static var fadeDuration: TimeInterval  { get }
    
    var players: [String: AVAudioPlayer?] { get }
    
    var data: [Sound] { get }
    
    var audioRepository: AudioRepository? { get }
    
    var allHasStopped: Bool { get }
    
    var preloadList: Set<String> { get }
    
    func stopAll()
    func pauseAll()
    func deleteAll()
    func load()
    
    func load(sound: Sound?)
    func play(sound: Sound?)
    func stop(sound: Sound?)
    func getPlayerFor(sound: Sound?) -> AVAudioPlayer? 
    
    // Wird in Zukunft mit durch load(sound) ersetzt
    func loadSound(ressource: String?, playerType: AudioPlayerType, isLocal: Bool)
    
    func playSound(playerType: AudioPlayerType, useFade: Bool?)
    
    func setVolume(_ volume: Float, playerType: AudioPlayerType, fadeDuration: TimeInterval)
    func stopAudio(playerType: AudioPlayerType)
    func pause(playerType: AudioPlayerType)
    func setVolumeForAll(_ volume: Float)
    func playAllAudios()
    func playAllBackgrounds()
    func setCorrectVolumeForAll()
    func endMeditation()
    
    func audioPreloaded(ressource: String) -> Bool
}
