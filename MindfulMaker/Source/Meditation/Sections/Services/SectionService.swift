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
    var inputSection:  MeditationSection? { get set }
    var outputSection:  MeditationSection? { get set }
    
    func delete(section: MeditationSection?)
}

class SectionServiceImpl: SectionService {
    var repository: any AudioRepository
    var meditationService: MeditationService
    var inputSection: MeditationSection?
    var outputSection: MeditationSection?
    
    // für data verantwortlich
    var data: [MeditationSection] = []
 
    init(meditationService: MeditationService,
         repository: AudioRepository) {
        self.meditationService = meditationService
        self.repository = repository
    }
    
    func loadData() {
        
    }
    
    func delete(section: MeditationSection?) {
        print("TODO DELETE SECTION")
    }
}
