//
//  MeditationReason.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

struct MeditationReason: Equatable {
    let id: String
    let lang: String
    let title: String
    let description: String
    
    init(id: String = UUID().uuidString, lang: String, title: String, description: String) {
        self.id = id
        self.lang = lang
        self.title = title
        self.description = description
    }
    
    func toObject() -> ReasonObject {
        let object = ReasonObject()
        
        object.id = id
        object.title = title
        object.lang = lang
        object.descr = description
        
        return object
    }
}
