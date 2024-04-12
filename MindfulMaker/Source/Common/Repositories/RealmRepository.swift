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
            guard let realmFilePath = Bundle.main.path(forResource: "seed.realm", ofType: nil) else {
                fatalError("Pre-populated Realm database file not found")
            }
                        
            guard let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
                fatalError("Documents directory not found")
            }
            
            let realmURL = documentsURL.appendingPathComponent("mindfulmaker.realm")
            
            let config = Realm.Configuration(
                fileURL: realmURL,
                schemaVersion: 2,
                seedFilePath: URL(fileURLWithPath: realmFilePath)
            )
                        
            realm = try Realm(configuration: config)
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
    }
}
