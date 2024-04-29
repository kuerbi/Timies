//
//  Constants.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

import UIKit

struct K {
    static let appName = "Timies"
    static let appID = "6474789246"
    static let bundleIdentifier = "de.goleniamichael.mindfulmaker"
    
    static let maxTime: Float = 60 * 60
    
    static let animationDuration = 0.25
    static let releaseNumber = 3
    static let cornerRadius = 12.0
    
    #if DEBUG
    static let maxMeditatedBeforeSeeInfo = 3
    #else
    static let maxMeditatedBeforeSeeInfo = 3
    #endif
    
    static var appVersion: String? {
        if let infoDictionary = Bundle.main.infoDictionary {
            if let version = infoDictionary["CFBundleShortVersionString"] as? String {
                return version
            }
        }
        
        return nil
    }
    
    static var shareAppLink: String {
        "https://apps.apple.com/app/id\(Self.appID)"
    }
    
    struct Features {
        #if RELEASE
            static let maxHistory = 30
            static let minSessionsBeforeSeePremium = 30
            static let maxMeditationDuration = 60 * 30
        #else
            static let maxHistory = 30
            static let minSessionsBeforeSeePremium = 30
            static let maxMeditationDuration = 60 * 30
        #endif
    }

    struct Colors {
        static let editableColor = UIColor.systemPurple
        static let myWhite = UIColor(named: "MyWhite")!
        static let myBlack = UIColor(named: "MyBlack")!
        static let premium = UIColor(named: "Premium")!
        static let tintColor = UIColor(named: "TintColor")!
        static let premiumButton = UIColor(named: "PremiumButton")!
        static let note = UIColor(named: "Note")!
        static let timeViewColor = UIColor(named: "MyBlack")!
        static let timeViewTintColor = tintColor
    }
    
    struct UserDefaults {
        static let displayStatus = "isDisplayStatusLocked"
        static let mood = "UserMood"
        static let previewMusicPaused = "PreviewMusicPaused"
        static let language = "language"
        static let notification = "notificationOn"
        static let interfaceStyle = "InterfaceStyle"
        static let firstStart = "FirstStart"
        static let releaseNumber = "ReleaseNumber"
        static let timerType = "TimerType"
        static let shareMeditationDialogShown = "ShareMeditationDialogShown"
        static let preloading = "Preloading"
        static let prepareDuration = "PrepareDuration"
        static let beginnsDark = "BeginsDark"
    }

    struct Segues {
        static let goToMeditation = "GoToMeditation"
        static let goToMeditationDetail = "GoToMeditationDetail"
        static let goToMeditationCreate = "GoToMeditationCreate"
        static let goToArchive = "GoToArchive"
        static let goToLicenses = "GoToLicenses"
        static let goToAuthor = "GoToAuthor"
        static let embedNote = "embedNote"
        static let goToPrepareMeditation = "GoToPrepareMeditation"
    }
    
    struct Notifications {
        static let changeInterfaceNotification = NSNotification.Name("changeInterface")
        static let changeLanguageNotification = NSNotification.Name("changeLanguage")
        static let inAppPurchasedNotification = NSNotification.Name("inAppPurchased")
        static let inAppRestoredNotification = NSNotification.Name("inAppRestored")
        static let preloadFiles = NSNotification.Name("preloadFiles")
    }
}
