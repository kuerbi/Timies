//
//  Constants.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

import UIKit

struct K {
    static let appName = "Mindful Maker"
    
    struct Colors {
        static let editableColor = UIColor.systemPurple
    }
    
    struct UserDefaults {
        static let displayStatus = "isDisplayStatusLocked"
        static let mood = "UserMood"
        static let previewMusicPaused = "PreviewMusicPaused"
    }
    
    struct Segues {
        static let goToMeditation = "GoToMeditation"
        static let goToMeditationDetail = "GoToMeditationDetail"
        static let goToMeditationCreate = "GoToMeditationCreate"
        static let goToArchive = "GoToArchive"
    }
}
