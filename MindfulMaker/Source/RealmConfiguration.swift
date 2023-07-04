//
//  RealmConfiguration.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 04.07.23.
//

import RealmSwift

enum RealmConfig {
    static var uiTests: Realm.Configuration {
        // Specify the configuration for UI tests
        var config = Realm.Configuration()
        config.inMemoryIdentifier = "UITestRealm"
        return config
    }
    
    static var defaultConfig: Realm.Configuration {
        // Specify the default configuration for production code
        return Realm.Configuration.defaultConfiguration
    }
}
