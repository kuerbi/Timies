//
//  WhatsNewService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.04.24.
//

import Foundation

struct WhatsNewModel: Codable {
    let title: String
    let body: String
}

struct WhatsNew: Codable {
    let releases: [String: [WhatsNewModel]]
}

class WhatsNewService {
    public private(set) var news: [WhatsNewModel] = []
    
    /// Load  a list of new features for the user
    func loadFeaturesList() {
        news = []
        
        if let whatsNew = loadWhatsNewFile() {
            let currentRelease = K.releaseNumber
            let userRelease = UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber)
            
            print("Current Release: \(currentRelease)")
            print("User Release Release: \(userRelease)")

            for i in (userRelease+1)...currentRelease {
                if let features = whatsNew.releases[String(i)] {
                    news.append(contentsOf: features)
                }
            }
        }
    }
    
    private func loadWhatsNewFile() -> WhatsNew? {
        if let plistPath = Bundle.main.path(forResource: "WhatsNew", ofType: "plist") {
            if let plistData = FileManager.default.contents(atPath: plistPath) {
                do {
                    let decoder = PropertyListDecoder()
                    let whatsNew = try decoder.decode(WhatsNew.self, from: plistData)
                    return whatsNew
                } catch {
                    print("Error reading plist: \(error)")
                }
            } else {
                print("Error: Unable to read data from plist file.")
            }
        } else {
            print("Error: Unable to locate plist file in bundle.")
        }
        
        return nil
    }
}
