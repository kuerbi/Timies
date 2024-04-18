//
//  InformerService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.04.24.
//

import Foundation
import StoreKit

// Informiert den Benutzer über Updates
protocol InformerService {
    func checkForNewVersion(completion: @escaping ((_: Bool, String) -> Void))
    func openAppStore(controller: UIViewController?)
}

struct UpdateInfo: Codable {
    let releaseBuild: Int
    let version: String
}

class InformerServiceImpl: InformerService {
    let endpoint = "https://baumapps.de/apps/mindfulmaker/update.json"
    
    func checkForNewVersion(completion: @escaping ((_: Bool, String) -> Void)) {
        print(#function)
        let url = URL(string: endpoint)!
        
        let configuration = URLSessionConfiguration.ephemeral
        let session = URLSession(configuration: configuration)
    
        let task = session.dataTask(with: url) {(data, response, error) in
            DispatchQueue.main.async {
                guard let data = data else { completion(false, ""); return }
                
                let decoder = JSONDecoder()
                
                if let decoded = try? decoder.decode(UpdateInfo.self, from: data) {
                    if let appVersion = K.appVersion {
                        print("Local App Version: \(appVersion)")
                        print("Server App Version: \(decoded.version)")

                        completion(appVersion != decoded.version, decoded.version)
                    } else {
                        completion(false, "")
                    }
                } else {
                    completion(false, "")
                }
            
                
            }
        }

        task.resume()
    }
    
    func openAppStore(controller: UIViewController?) {
//        let appId = K.appID
//        
//        let storeViewController = SKStoreProductViewController()
//        storeViewController.delegate = self
//        
//        let parameters = [ SKStoreProductParameterITunesItemIdentifier : appId ]
//        storeViewController.loadProduct(withParameters: parameters) { [weak self] (result, error) in
//            if let error = error {
//                print("Failed to load App Store: \(error.localizedDescription)")
//            } else {
//                self?.present(storeViewController, animated: true, completion: nil)
//            }
//        }
    }

}
