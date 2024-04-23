//
//  TimiesDataService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.04.24.
//

import Foundation

protocol TimiesDataService: AnyObject, DataService where Data == Meditation {
    var meditation: Meditation? { get set }
    
    func load(isArchived: Bool);
    func archiveMeditation(meditation: Meditation)
    func createOrUpdateMeditation(update: Bool, completion: (Bool) -> Void)
    func insertSectionAt(_ section: MeditationSection, at: Int)
    func updateSectionAt(_ section: MeditationSection, at: Int)
    func delete(section: MeditationSection?)
}

class TimiesDataServiceImpl: TimiesDataService {
    var meditation: Meditation?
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
    
    func create(data: Meditation) {
        repository?.create(meditation: data)
    }
    
    func update(data: Meditation) {
        //if meditation != copyOfMeditation {
        repository?.update(meditation: meditation)
      //  }
    }
    
    func delete(data: Meditation) {
        
    }
    
    func archiveMeditation(meditation: Meditation) {
        repository?.archive(meditation: meditation, true)
    }
    
    func createOrUpdateMeditation(update: Bool, completion: (Bool) -> Void) {
        guard let meditation = meditation else { return }
        
        let hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
        
        if !hasPremium && meditation.totalDuration > K.Features.maxMeditationDuration {
            completion(true)
            return
        }
        
        if (update) {
            self.update(data: meditation)
        } else {
            self.create(data: meditation)
        }
        
        completion(false)
    }
    
    func delete(section: MeditationSection?) {
        guard let section = section else { return }
        
        meditation?.sections.removeAll { s in
            s.id == section.id
        }
    }
    
    func insertSectionAt(_ section: MeditationSection, at: Int) {
        meditation?.sections.insert(section, at: at)
    }
    
    func updateSectionAt(_ section: MeditationSection, at: Int) {
        meditation?.sections[at] = section
    }
}
