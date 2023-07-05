//
//  MeditationRepositoryMock.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

class MeditationRepositoryMock: MeditationRepository {
    func delete(meditation: Meditation) {
        
    }
    
    func getMeditations(isArchived: Bool) -> [Meditation] {
        return []
    }
    
    func archive(meditation: Meditation, _ yes: Bool) {
        
    }
    
    func deleteAll() {
        
    }

    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection] {
        return []
    }
    
    func replace(meditation: Meditation) {
        
    }
    
    func create(meditation: Meditation) {
        
    }
    
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection) {
        
    }
}
