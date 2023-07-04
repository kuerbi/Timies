//
//  MeditaitonOverviewUITest.swift
//  MindfulMakerUITests
//
//  Created by Michael Golenia on 04.07.23.
//

import XCTest
import Swinject
import SwinjectStoryboard
@testable import MindfulMaker

final class MeditationOverviewUITest: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false

        Container.loggingFunction = nil
        
        let container = Container()

        container.storyboardInitCompleted(MeditationOverviewViewController.self) { r, vc in
            vc.repository = r.resolve(MeditationRepository.self)
            vc.meditationService = r.resolve(MeditationService.self)
        }
        
        SwinjectStoryboard.defaultContainer = container
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }
}
