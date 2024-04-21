//
//  SoundRepository.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation
import RealmSwift

protocol SoundRepository {
    func getSounds() -> LazyFilterSequence<Results<SoundObject>>
    func getMusics() -> LazyFilterSequence<Results<SoundObject>>
}

class SoundRepositoryImpl: RealmRepository, SoundRepository {
    func getSounds() -> LazyFilterSequence<Results<SoundObject>> {
        let objects = realm.objects(SoundObject.self).filter { $0.type == AudioPlayerType.sound.rawValue }
        
        return objects
    }
    
    func getMusics() -> LazyFilterSequence<Results<SoundObject>> {
        let objects = realm.objects(SoundObject.self).filter { $0.type == AudioPlayerType.music.rawValue }
        
        return objects
    }
    
    func addSound(sound: SoundObject) {
        try! realm.write {
            realm.add(sound)
        }
    }
}
