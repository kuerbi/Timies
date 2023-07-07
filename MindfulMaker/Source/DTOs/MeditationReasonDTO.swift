//
//  MeditationReasonDTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 07.07.23.
//

import RealmSwift

struct MeditationReasonDTO: DTO {
    typealias Domain = MeditationReason
    typealias Object = ReasonObject
    
    let id: Int
    let title: String
    let description: String
    
    func toDomain() -> Domain {
        MeditationReason(
            id: id,
            title: title,
            description: description
        )
    }
    
    static func fromDomain(_ domain: Domain) -> MeditationReasonDTO {
        MeditationReasonDTO(
            id: domain.id,
            title: domain.title,
            description: domain.description
        )
    }
    
    static func fromObject(_ object: Object) -> MeditationReasonDTO {
        MeditationReasonDTO(
            id: object.id,
            title: object.title,
            description: object.descr
        )
    }
}
