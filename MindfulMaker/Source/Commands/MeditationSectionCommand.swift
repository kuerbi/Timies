//
//  MeditationSectionCommand.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import Foundation

protocol MeditationSectionCommand {
    var section: MeditationSection { get set }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void)
    func pause()
    func resume()
    func clean()
}

protocol MeditationSectionCommandAudio: MeditationSectionCommand {
    var audioService: AudioService? { get set }
}
