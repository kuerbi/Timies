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
    
    let id: String
    let title: String
    let description: String
    let lang: String
    
    func toDomain() -> Domain? {
        MeditationReason(
            id: id,
            lang: lang,
            title: title,
            description: description
        )
    }
    
    static func fromDomain(_ domain: Domain?) -> MeditationReasonDTO? {
        guard let domain = domain else { return nil }
        
        return MeditationReasonDTO(
            id: domain.id,
            title: domain.title,
            description: domain.description,
            lang: domain.lang
        )
    }
    
    static func fromObject(_ object: Object?) -> MeditationReasonDTO? {
        if let object = object {
            return MeditationReasonDTO(
                id: object.id,
                title: object.title,
                description: object.descr,
                lang: object.lang
            )
        }
        
        return nil
    }
    
    func toObject() -> ReasonObject? {
        let object = ReasonObject()
        
        object.id = id
        object.descr = description
        object.lang = lang
        object.title = title
        
        return object
    }
}
