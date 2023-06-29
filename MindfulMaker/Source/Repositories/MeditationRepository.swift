//
//  MeditationRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

protocol MeditationRepository {
    func getMeditations() -> [Meditation]
    func getAllSections(meditation: Meditation) -> [MeditationSection]
    func replaceSections(meditation: Meditation, sections: [MeditationSection])
}
