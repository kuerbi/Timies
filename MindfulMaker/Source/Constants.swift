//
//  Constants.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

struct K {
    static let appName = "Meditation App"
    
    struct UserDefaults {
        static let displayStatus = "isDisplayStatusLocked"
        static let mood = "UserMood"
        static let previewMusicPaused = "PreviewMusicPaused"
    }
    
    struct Segues {
        static let goToMeditation = "GoToMeditation"
        static let goToMeditationDetail = "GoToMeditationDetail"
        static let goToMeditationCreate = "GoToMeditationCreate"
        static let goToMeditationEdit = "GoToMeditationEdit"
    }
}
