//
//  SectionService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import Foundation

protocol SectionService {
    var meditationService: MeditationService { get }
    var inputSection:  MeditationSection? { get set }
    var outputSection:  MeditationSection? { get set }
}

class SectionServiceImpl: SectionService {
    var meditationService: MeditationService

    var inputSection: MeditationSection?
    var outputSection: MeditationSection?
    
    init(meditationService: MeditationService) {
        self.meditationService = meditationService
    }
}
