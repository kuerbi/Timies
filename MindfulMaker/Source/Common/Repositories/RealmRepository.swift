//
//  RealmRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 29.06.23.
//

import RealmSwift
import Foundation

class RealmRepository {
    static var isTesting = false
    
    // important: don't change the keychainIdentifier
    static let keychainIdentifier = "com.baumapps.mindfulmaker.encryption.key"
    
    static var encryptionKey: Data?
    static var seedFilePath: String = ""
    static var documentsURL: URL? = nil
    static var encryptedRealmURL: URL? = nil
    static var unencryptedRealmURL: URL? = nil
    static let schemaVersion: UInt64 = 5
    
    var realm: Realm!
    
    /// Initialize the new realm
    static func initRealm() {
        Self.seedFilePath = Bundle.main.path(forResource: "seed.realm", ofType: nil)!
        Self.documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
 
        Self.unencryptedRealmURL = Self.documentsURL?.appendingPathComponent("mindfulmaker.realm")
        
        Self.encryptedRealmURL = Self.documentsURL?.appendingPathComponent("mindfulmaker_encrypted.realm")
        
        // Generate Encryption key
        Self.encryptionKey = Self.loadKeyFromKeychain()

        if Self.encryptionKey == nil {
            if let key = Self.generateRealmEncryptionKey() {
                Self.saveKeyToKeychain(key: key)
                Self.encryptionKey = Self.loadKeyFromKeychain()
            }
        }
        
        let oldConfig = Realm.Configuration(
            fileURL: Self.unencryptedRealmURL,
            schemaVersion: 2,
            seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
        )
                
        #if DEBUG
            let newConfig = Realm.Configuration(
                fileURL: Self.unencryptedRealmURL,
                schemaVersion: Self.schemaVersion
            )
        #else
            let newConfig = Realm.Configuration(
                fileURL: Self.encryptedRealmURL,
                encryptionKey: Self.encryptionKey,
                schemaVersion: Self.schemaVersion
            )
        #endif
        
        Self.encryptedRealmURL = Self.documentsURL?.appendingPathComponent("mindfulmaker_encrypted.realm")
        
        #if RELEASE
        if !Realm.fileExists(for: newConfig) && Realm.fileExists(for: oldConfig) {
            print("Setup encrypted Database")
            
            autoreleasepool {
                do {
                    let oldRealm = try Realm(configuration: oldConfig)
                    try oldRealm.writeCopy(configuration: newConfig)
                    oldRealm.deleteAll()
                    oldRealm.invalidate()
                } catch {
                    fatalError(error.localizedDescription)
                }
            }
        } else {
            try! _ = Realm.deleteFiles(for: oldConfig)
            print("Delete old database")
        }
        #endif
   
    }
    
    init() {
        #if DEBUG
            let newConfig = Realm.Configuration(
                fileURL: Self.unencryptedRealmURL,
                schemaVersion: Self.schemaVersion,
                seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
            )
        #else
            let newConfig = Realm.Configuration(
                fileURL: Self.encryptedRealmURL,
                encryptionKey: Self.encryptionKey,
                schemaVersion: Self.schemaVersion,
                seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
            )
        #endif
        
        do {
            realm = try Realm(configuration: newConfig)
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
    }
        
    private static func generateRealmEncryptionKey() -> Data? {
        var bytes = [UInt8](repeating: 0, count: 64)
        let result = SecRandomCopyBytes(kSecRandomDefault, 64, &bytes)

        guard result == errSecSuccess else {
            return nil
        }
            
        return Data(bytes)
    }
    
    // Funktion zum Speichern des Schlüssels im Schlüsselbund
    private static func saveKeyToKeychain(key: Data, serviceName: String = "\(K.appName) Key") {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: Self.keychainIdentifier,
            kSecAttrService as String: serviceName, // Set the service name
            kSecValueData as String: key
        ]
        
        SecItemDelete(query as CFDictionary)
        let _ = SecItemAdd(query as CFDictionary, nil)
    }
    
    // Funktion zum Laden des Schlüssels aus dem Schlüsselbund
    private static func loadKeyFromKeychain() -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: Self.keychainIdentifier,
            kSecReturnData as String: kCFBooleanTrue!,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess, let data = result as? Data else {
            return nil
        }
        
        return data
    }
}
