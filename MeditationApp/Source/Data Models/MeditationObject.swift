//
//  MeditationData.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import RealmSwift
import Foundation

final class MeditationObject: Object {
    @objc dynamic var title = ""
    @objc dynamic var subtitle = ""
    
    func duration() -> Double {
        var duration = 0.0
        
        meditationSectionsDTO.forEach { section in
            duration += section.duration
        }
                
        return duration
    }
    
    let meditationSectionsDTO = List<MeditationSectionObject>()
}
