//
//  SoundService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import Foundation


protocol DataService {
    associatedtype Data
    
    var data: [Data]? { get set }
    
    func loadData()
}
