//
//  MeditationRepositoryMock.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

class MeditationRepositoryMock: MeditationRepository {
    func deleteAll() {
        
    }
    
    func getMeditations() -> [Meditation] {
        return []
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
