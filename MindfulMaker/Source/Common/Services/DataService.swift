//
//  DataService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.04.24.
//

import Foundation

protocol DataService {
    associatedtype Data

    var data: [Data]? { get }

    func load()
    func create()
    func update()
    func delete()
}
