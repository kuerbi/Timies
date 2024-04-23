//
//  TimiesDataService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.04.24.
//

import Foundation

protocol TimiesDataService: DataService where Data == Meditation {
    func load(isArchived: Bool);
}

class TimiesDataServiceImpl: TimiesDataService {
    var data: [Meditation]?
    
    let repository: MeditationRepository?
    
    init(repository: MeditationRepository?) {
        self.repository = repository
    }
    
    func load() {
        
    }
    
    func load(isArchived: Bool) {
       data = repository?.getMeditations(isArchived: isArchived)
    }
    
    func create() {
        
    }
    
    func update() {
        
    }
    
    func delete() {
        
    }
}
