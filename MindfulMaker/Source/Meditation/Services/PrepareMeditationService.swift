//
//  PrepareMeditationService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.04.24.
//

import Foundation

class PrepareMeditationService {
    var duration: Seconds {
        set {
            UserDefaults.standard.set(newValue, forKey: K.UserDefaults.prepareDuration)
        }
        
        get {
           UserDefaults.standard.integer(forKey: K.UserDefaults.prepareDuration)
        }
    }
    
    func hasPrepare() -> Bool {
        return duration > 0
    }
}
