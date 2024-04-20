//
//  SectionSoundService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import Foundation

protocol SectionSoundService {
    var parent: SectionService? { get set }
    var sections: [MeditationSection] { get }
    var data: [MeditationSection] { get}
    var repository: AudioRepository { get }
    
    func loadData()
}


class SectionSoundServiceImpl: SectionSoundService {
    var parent: SectionService?
    var sections: [MeditationSection] = []
    var data: [MeditationSection] = []
    var repository: any AudioRepository

    init(repository: AudioRepository) {
        self.repository = repository
    }
    
    func loadData() {
    
        data = try repository.sounds 
    }
}
