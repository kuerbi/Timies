//
//  MoodService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.04.24.
//

import Foundation

protocol MoodService {
    var moods: [Mood2] { get }
    var currentMood: Mood2? { get }

    
    func getMoodById(id: Int) -> Mood2?
}

class MoodServiceImpl: MoodService {
    var currentMood: Mood2?
    
    let moods: [Mood2] = [
        Mood2(id: 0, name: "No Answer", emoticon: "😶"),
        Mood2(id: 1, name: "Okay", emoticon: "😐", isPremium: false),
        Mood2(id: 2, name: "Good", emoticon: "🙂", isPremium: false),
        Mood2(id: 3, name: "Joyful", emoticon: "😃", isPremium: false),
        Mood2(id: 4, name: "Overjoyed", emoticon: "😄", isPremium: false),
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
    
    func changeMood(byId id: Int) {
        currentMood = moods.first { $0.id == id }
    }
    
    func getMoodById(id: Int) -> Mood2? {
        currentMood = moods.first { $0.id == id }
                
        return currentMood
    }
}
