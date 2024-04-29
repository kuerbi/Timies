//
//  MyTabBarController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import IQKeyboardManagerSwift
import SwinjectStoryboard
import Toast

class RootViewController: UITabBarController {
    var settingsService: SettingsService?
    var informerService: InformerService?
    var timer: Timer?
    var observer: Any?

    override func viewDidLoad() {
        super.viewDidLoad()

        tabBar.tintColor = K.Colors.tintColor
        
        showNewUpdatesIfExists()
        
        // Prüfe jeden Tag auf neue Version
        timer = Timer.scheduledTimer(withTimeInterval: 60 * 60 * 24, repeats: true) { timer in
            self.showNewUpdatesIfExists()
        }
        
        observer = NotificationCenter.default.addObserver(forName: K.Notifications.inAppRestoredNotification, object: nil, queue: nil) { notification in
            let toast = Toast.text("restored_purchasement".localized())
            toast.show()
        }
    }
    
    private func showNewUpdatesIfExists() {
        #if RELEASE
        self.informerService?.checkForNewVersion() { hasUpdate, version in
            if hasUpdate {
                self.showMessage(version: version)
            }
        }
        #endif
    }
    
    deinit {
        timer?.invalidate()
        timer = nil
        
        if let observer = observer {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    private func showMessage(version: String) {
        guard let appVersion = K.appVersion else { return }
        
        print("Show Update Message")
        
        let alert = UIAlertController(title: "inform_update_title".localized(), message: String(format: "inform_update_body".localized(), K.appName, version), preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Not Now".localized(), style: .default, handler: { _ in
            self.dismiss(animated: true)
        }))
        
        alert.addAction(UIAlertAction(title: "Update".localized(), style: .default, handler: { _ in
            if let appStoreURL = URL(string: "itms-apps://itunes.apple.com/app/\(K.appID)") {
                UIApplication.shared.open(appStoreURL, options: [:], completionHandler: nil)
            }
            self.dismiss(animated: false)
        }))
        
        self.present(alert, animated: true, completion: nil)
    }
}
