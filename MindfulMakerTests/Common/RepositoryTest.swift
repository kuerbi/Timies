//
//  RepositoryTest.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 30.04.24.
//

@testable import MindfulMaker

import XCTest
import RealmSwift

class RepositoryTest: XCTestCase {    
    override func setUp() {
        RealmRepository.isTesting = true
        Realm.Configuration.defaultConfiguration.inMemoryIdentifier = self.name
    }
}
