//
//  MeditationRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

protocol MeditationRepository: AnyObject {
    func getMeditations(isArchived: Bool) -> [Meditation]
    func getAllSectionsFrom(meditation: Meditation) -> [MeditationSection]
    func replace(meditation: Meditation)
    func create(meditation: Meditation)
    func deleteSectionFrom(meditation: Meditation, section: MeditationSection)
    func deleteAll()
    func archive(meditation: Meditation, _ yes: Bool)
    func delete(meditation: Meditation)
}
