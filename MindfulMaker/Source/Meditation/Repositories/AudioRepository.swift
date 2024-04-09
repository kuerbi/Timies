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
}
