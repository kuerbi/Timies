//
//  TimiesDataService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.04.24.
//

import Foundation

protocol TimiesDataService: AnyObject, DataService where Data == Meditation {
    var meditation: Meditation? { get set }
    var meditationCopy: Meditation? { get }
    var hasChanges: Bool { get }

    func load(isArchived: Bool);
    func makeCopyOfMeditation();
    func archiveMeditation()
    func createOrUpdateMeditation(update: Bool, completion: (Bool) -> Void)
    func insertSectionAt(_ section: MeditationSection, at: Int)
    func updateSectionAt(_ section: MeditationSection, at: Int)
    func delete(section: MeditationSection?)
    func resetTimie()
    func reorder(from: Int, to: Int)
}

class TimiesDataServiceImpl: TimiesDataService {
    var meditation: Meditation?
    var meditationCopy: Meditation?
    var data: [Meditation]?
    
    var hasChanges: Bool {
        return meditation != meditationCopy
    }
    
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
    
    func makeCopyOfMeditation() {
        meditationCopy = meditation?.copy()
    }
    
    func update(data: Meditation) {
        if meditation != meditationCopy {
            repository?.update(meditation: meditation)
        }
    }
    
    func delete(data: Meditation) {
        
    }
    
    func archiveMeditation() {
        guard let meditation = meditation else { return }
        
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
        
        meditation?.sections.removeAll { $0.id == section.id }
    }
    
    func insertSectionAt(_ section: MeditationSection, at: Int) {
        meditation?.sections.insert(section, at: at)
    }
    
    func updateSectionAt(_ section: MeditationSection, at: Int) {
        meditation?.sections[at] = section
    }
    
    func resetTimie() {
        if meditationCopy != nil {
            meditation = meditationCopy
        }
    }
    
    func reorder(from sourceIndex: Int, to destinationIndex: Int) {
        if let element = data?.remove(at: sourceIndex) {
            data?.insert(element, at: destinationIndex)
        }
        
        repository?.reorder(from: sourceIndex, to: destinationIndex)
    }
}
