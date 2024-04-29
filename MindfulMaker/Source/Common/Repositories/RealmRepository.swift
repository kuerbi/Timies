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
    static let keychainIdentifier = "com.baumapps.timies.database-encryption.key"
    
    static var encryptionKey: Data?
    static var seedFilePath: String = ""
    static var documentsURL: URL? = nil
    static var encryptedRealmURL: URL? = nil
    static var unencryptedRealmURL: URL? = nil
    static let schemaVersion: UInt64 = 15
    
    var realm: Realm!
    
    static var counter = 0
    
    static var newRealmConfig: Realm.Configuration {
        Self.counter = 0
        
        let migrationBlock: MigrationBlock = { migration, oldSchemaVersion in
            print(oldSchemaVersion)
            
            if oldSchemaVersion < 6 {
                migration.renameProperty(onType: SectionObject.className(), from: "ressource", to: "path")
            }
            
            if oldSchemaVersion < 16 {
                migration.enumerateObjects(ofType: MeditationObject.className()) { oldObject, newObject in
                    newObject?["position"] = Self.counter
                    
                    Self.counter += 1;
                }
            }
        }
        
        #if RELEASE
        return Realm.Configuration(
            fileURL: Self.encryptedRealmURL,
            encryptionKey: Self.encryptionKey,
            schemaVersion: Self.schemaVersion,
            migrationBlock: migrationBlock,
            seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
        )
        #else
        return Realm.Configuration(
            schemaVersion: Self.schemaVersion,
            migrationBlock: migrationBlock,
            seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
        )
        #endif
    }
    
    
    static var oldRealmConfig: Realm.Configuration {
        return Realm.Configuration(
            fileURL: Self.unencryptedRealmURL,
            schemaVersion: Self.schemaVersion
        )
    }
    
    static func setVariables() {
        Self.seedFilePath = Bundle.main.path(forResource: "seed.realm", ofType: nil)!
        Self.documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        Self.unencryptedRealmURL = Self.documentsURL?.appendingPathComponent("mindfulmaker.realm")
        Self.encryptedRealmURL = Self.documentsURL?.appendingPathComponent("mindfulmaker_encrypted.realm")
        Self.encryptionKey = Self.loadKeyFromKeychain()
        if Self.encryptionKey == nil {
            if let key = Self.generateRealmEncryptionKey() {
                Self.saveKeyToKeychain(key: key)
                Self.encryptionKey = Self.loadKeyFromKeychain()
            }
        }
    }
    
    /// Initialize the new realm
    static func initRealm() {
        #if RELEASE
        let oldConfig = Realm.Configuration(
            fileURL: Self.unencryptedRealmURL,
            schemaVersion: Self.schemaVersion,
            seedFilePath: URL(fileURLWithPath: Self.seedFilePath)
        )
    
        let newFileExists = Realm.fileExists(for: Self.newRealmConfig)
        
        if !newFileExists {
            let _ = try! Realm(configuration: oldConfig)
            
            autoreleasepool {
                do {
                    let oldRealm = try Realm(configuration: oldConfig)
                    try oldRealm.writeCopy(configuration: Self.newRealmConfig)
                    
                    print("Copied old realm to new realm.")
                } catch {
                    fatalError(error.localizedDescription)
                }
            }
        } else {
            _ = try! Realm.deleteFiles(for: oldConfig)
            print("delete old")
        }
        #endif
    }
        
    init() {
        do {
            realm = try Realm(configuration: Self.newRealmConfig)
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
    private static func saveKeyToKeychain(key: Data, serviceName: String = "\(K.appName) Database Key") {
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
