//
//  MindfulMakerUITests.swift
//  MindfulMakerUITests
//
//  Created by Michael Golenia on 04.07.23.
//

import XCTest
import RealmSwift

final class MindfulMakerUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testTableViewShouldBeEmptyIfThereAreNoMeditations() throws {
        let app = XCUIApplication()
        app.launchArguments = ["no-meditations"]
        app.launch()
                
        XCTAssertEqual(app.tables.cells.count, 0)
    }
    
    func testTableViewShouldHave3Meditations() throws {
        let app = XCUIApplication()
        app.launchArguments = ["3-meditations"]
        app.launch()
                
        XCTAssertEqual(app.tables.cells.count, 3)
    }

//    func xtestLaunchPerformance() throws {
//        if #available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 7.0, *) {
//            // This measures how long it takes to launch your application.
//            measure(metrics: [XCTApplicationLaunchMetric()]) {
//                XCUIApplication().launch()
//            }
//        }
//    }
}
