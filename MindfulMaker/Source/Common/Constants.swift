//
//  Constants.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

import UIKit

struct K {
    static let appName = "Mindful Maker"
    static let appID = "6474789246"
    
    static let animationDuration = 0.25
    static let releaseNumber = 3
    
    static let cornerRadius = 12.0

    struct Colors {
        static let editableColor = UIColor.systemPurple
        static let myWhite = UIColor(named: "MyWhite")!
        static let myBlack = UIColor(named: "MyBlack")!

        static let tintColor = UIColor(named: "TintColor")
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
    }
    
    struct Segues {
        static let goToMeditation = "GoToMeditation"
        static let goToMeditationDetail = "GoToMeditationDetail"
        static let goToMeditationCreate = "GoToMeditationCreate"
        static let goToArchive = "GoToArchive"
        static let goToLicenses = "GoToLicenses"
        static let goToAuthor = "GoToAuthor"
        static let embedNote = "embedNote"
    }
    
    struct Notifications {
        static let changeInterfaceNotification = NSNotification.Name("changeInterface")
        static let changeLanguageNotification = NSNotification.Name("changeLanguage")
    }
}
