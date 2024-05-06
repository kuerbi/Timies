//
//  SceneDelegate.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.06.23.
//

import UIKit
import AVFoundation

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let windowScene = (scene as? UIWindowScene) else { return }
                
        Bundle.setLanguage(UserDefaults.standard.string(forKey: K.UserDefaults.language) ?? "en")
        let storyboard = UIStoryboard.init(name: "Main", bundle: nil)
        let vc = storyboard.instantiateInitialViewController() as! RootViewController
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = vc
        self.window = window
        
        window.makeKeyAndVisible()
                
        // Interface Style
        NotificationCenter.default.addObserver(forName: K.Notifications.changeInterfaceNotification, object: nil, queue: nil) { notification in
            if #available(iOS 13.0, *) {
                let interfaceStyle = notification.userInfo?["interfaceStyle"] as! UIUserInterfaceStyle
                
                window.overrideUserInterfaceStyle = interfaceStyle
            }
        }

        if #available(iOS 13.0, *) {
            // Set the default appearance style for the entire app
            let interfaceStyle =  UIUserInterfaceStyle(safeRawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.interfaceStyle))
            
            window.overrideUserInterfaceStyle = interfaceStyle
        }
        
        print("Release Number: \(UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber))")
        
        // Show WhatsNew one time (if user hadn't see it)
        if UserDefaults.standard.integer(forKey: K.UserDefaults.releaseNumber) < K.releaseNumber {
            let vc = WhatsNewViewController()
//            vc.configure(title: "whats_new_title".localized(), body: "whats_new_body".localized())
            window.rootViewController?.present(vc, animated: true) {
                UserDefaults.standard.setValue(K.releaseNumber, forKey: K.UserDefaults.releaseNumber)
            }
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
        
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }
    


}

