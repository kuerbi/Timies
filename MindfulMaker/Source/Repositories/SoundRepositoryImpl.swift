//
//  SoundRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import Foundation

final class SoundRepositoryImpl: SoundRepository {
    func getSoundNames() -> [String] {
        return [
            "boen-300g",
            "boen-500g",
            "boen-700g",
            "boen-900g"
        ]
    }
}
