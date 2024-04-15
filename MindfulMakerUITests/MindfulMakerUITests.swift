////
////  MindfulMakerUITests.swift
////  MindfulMakerUITests
////
////  Created by Michael Golenia on 04.07.23.
////
//
//import XCTest
//import RealmSwift
//
//final class MindfulMakerUITests: XCTestCase {
//
//    override func setUpWithError() throws {
//        continueAfterFailure = false
//    }
//
//    override func tearDownWithError() throws {
//        
//    }
//
//    func testTableViewShouldBeEmptyIfThereAreNoMeditations() throws {
//        let app = XCUIApplication()
//        app.launchArguments = ["no-meditations"]
//        app.launch()
//                
//        XCTAssertEqual(app.tables.cells.count, 0)
//    }
//    
//    func testTableViewShouldHave3Meditations() throws {
//        let app = XCUIApplication()
//        app.launchArguments = ["3-meditations"]
//        app.launch()
//                
//        XCTAssertEqual(app.tables.cells.count, 3)
//    }
//}
