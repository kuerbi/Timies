//
//  MoodRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 17.04.24.
//

import Foundation

class Mood2 {
    let id: Int
    let name: String
    let description: String
    let emoticon: String
    let isPremium: Bool
    
    init(id: Int, name: String, description: String, emoticon: String, isPremium: Bool) {
        self.id = id
        self.name = name
        self.description = description
        self.emoticon = emoticon
        self.isPremium = isPremium
    }
    
    init(id: Int, name: String, emoticon: String, isPremium: Bool = true) {
        self.id = id
        self.name = name
        self.description = ""
        self.emoticon = emoticon
        self.isPremium = isPremium
    }
}

class MoodRepository {
    let moods: [Mood2] = [
        Mood2(id: 0, name: "", emoticon: ""),
        Mood2(id: 1, name: "Okay", emoticon: "😐"),
        Mood2(id: 2, name: "Good", emoticon: "🙂"),
        Mood2(id: 3, name: "Joyful", emoticon: "😃"),
        Mood2(id: 4, name: "Overjoyed", emoticon: "😄"),
        Mood2(id: 5, name: "Calm", emoticon: "🧘‍♂️"),
        Mood2(id: 6, name: "Connected", emoticon: "🌐"),
        Mood2(id: 7, name: "Fulfilled", emoticon: "😇"),
        Mood2(id: 8, name: "Energized", emoticon: "💪"),
        Mood2(id: 9, name: "Excited", emoticon: "🎉"),
        Mood2(id: 10, name: "Grateful", emoticon: "🙏"),
        Mood2(id: 11, name: "Happy", emoticon: "😊"),
        Mood2(id: 12, name: "Inspired", emoticon: "💡"),
        Mood2(id: 13, name: "Peaceful", emoticon: "☮️"),
        Mood2(id: 14, name: "Reflective", emoticon: "🤔"),
        Mood2(id: 15, name: "Relaxed", emoticon: "😌"),
        Mood2(id: 16, name: "Serene", emoticon: "🌿")
    ]
    


}
