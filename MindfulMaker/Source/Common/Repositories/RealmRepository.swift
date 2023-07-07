//
//  RealmRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift
import Foundation

class RealmRepository {
    let realm: Realm!
    
    init() {
        do {
            realm = try Realm(configuration: Self.getRealmConfiguration())
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
    }
    
    static private func getRealmConfiguration() -> Realm.Configuration {
        #if DEBUG
        if ProcessInfo.processInfo.environment["UITestMode"] != nil {
            return RealmConfig.uiTests
        }
        #endif
        
        return RealmConfig.defaultConfig
    }
}
