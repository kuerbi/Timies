//
//  Sound.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation

class Sound {
    let displayName: String
    let filename: String
    let isLocal: Bool
    
    init(displayName: String, filename: String, isLocal: Bool = true) {
        self.displayName = displayName
        self.filename = filename
        self.isLocal = isLocal
    }
}
