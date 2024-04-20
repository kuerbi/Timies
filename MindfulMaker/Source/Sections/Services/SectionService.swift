//
//  SectionService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import Foundation

protocol SectionService {
    var meditationService: MeditationService { get }
    var repository: AudioRepository { get }
    var inputSection:  MeditationSection { get set }
    var outputSection:  MeditationSection { get set }
}

class SectionServiceImpl: SectionService {
    var meditationService: MeditationService
    var repository: any AudioRepository
    var inputSection: MeditationSection
    var outputSection: MeditationSection
    var data: [MeditationSection]
 
    init(meditationService: MeditationService,
         repository: AudioRepository) {
        self.meditationService = meditationService
        self.repository = repository
    }
    
    func loadData() {
        
    }
}
