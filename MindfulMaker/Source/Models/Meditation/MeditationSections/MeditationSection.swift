//
//  MeditationSection.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import Foundation

typealias Seconds = Int

@objc protocol MeditationSection {
    var description: String { get }
    var value: String { get }
    var type: SectionType { get }
    @objc optional var path: String { get set }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void)
    func pause()
    func resume()
    func clean()
}

protocol MeditationSectionAudio: MeditationSection {
    var audioService: AudioService? { get set }
}
