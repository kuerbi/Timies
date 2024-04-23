//
//  DataService.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.04.24.
//

import Foundation

protocol DataService: AnyObject {
    associatedtype Data

    var data: [Data]? { get }

    func load()
    func create(data: Data)
    func update(data: Data)
    func delete(data: Data)
}
