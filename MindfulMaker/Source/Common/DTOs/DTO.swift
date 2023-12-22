//
//  DTO.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 07.07.23.
//

protocol DTO {
    associatedtype Domain
    associatedtype Object
    
    static func fromDomain(_ domain: Domain?) -> Self?
    static func fromObject(_ object: Object?) -> Self?
    func toDomain() -> Domain?
}
