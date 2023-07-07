//
//  MeditationRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

protocol MeditationRepository: AnyObject {
    var isDirty: Bool { get }
    var cachedMeditations: [Meditation] { get }
    
    func getMeditations(isArchived: Bool) -> [Meditation]
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection]
    func update(meditation: Meditation)
    func create(meditation: Meditation)
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection)
    func deleteAll()
    func archive(meditation: Meditation, _ yes: Bool)
    func delete(meditation: Meditation)
}
