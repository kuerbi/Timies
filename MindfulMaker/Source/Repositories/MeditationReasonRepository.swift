//
//  MeditationReasonRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 07.07.23.
//

import Foundation

protocol MeditationReasonRepository: AnyObject {
    func getReasons() -> [MeditationReason]
}
