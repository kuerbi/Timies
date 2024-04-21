//
//  NoteRepositoryImplTests.swift
//  MindfulMakerTests
//
//  Created by Michael Golenia on 13.04.24.
//

import XCTest
import RealmSwift
@testable import MindfulMaker

// Mock class to simulate RealmRepository
class MockRealmRepository: RealmRepository {
    init(realm: Realm) {
        super.init()
        
        self.realm = realm
    }
}

class NoteRepositoryImplTests: XCTestCase {
    var noteRepository: NoteRepositoryImpl!
    var mockRealmRepository: MockRealmRepository!
    var realm: Realm!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        
        // Initialize an in-memory Realm for testing
        realm = try Realm(configuration: Realm.Configuration(inMemoryIdentifier: "TestRealm"))
        mockRealmRepository = MockRealmRepository(realm: realm)
        noteRepository = NoteRepositoryImpl(realmRepository: mockRealmRepository)
    }

    override func tearDownWithError() throws {
        // Clean up Realm after each test
        try realm.write {
            realm.deleteAll()
        }
        realm.invalidate()
        mockRealmRepository = nil
        noteRepository = nil
        
        try super.tearDownWithError()
    }

    func testSaveNote() throws {
        // Given
        let sessionObject = SessionObject()
        sessionObject.id = "session1"
        
        let note = Note(date: Date(), text: "Test Note")
        
        // When
        noteRepository.saveNote(note: note, session: sessionObject, meditationId: "")
        
        // Then
        XCTAssertEqual(realm.objects(NoteObject.self).count, 1)
        XCTAssertEqual(sessionObject.notes.count, 1)
        XCTAssertEqual(sessionObject.notes.first?.text, "Test Note")
    }
    
    func testLoadNotesBySessionId() throws {
        // Given
        let sessionObject = SessionObject()
        sessionObject.id = "session1"
                
        try! realm.write {
            realm.add(sessionObject)
        }
        
        noteRepository.saveNote(note: Note(date: Date(), text: "Test 1"), session: sessionObject)
        noteRepository.saveNote(note: Note(date: Date(), text: "Test 2"), session: sessionObject)

        // When
        let loadedNotes = noteRepository.loadNotes(bySessionId: sessionObject.id)
        
        // Then
        XCTAssertEqual(loadedNotes.count, 2)
        XCTAssertEqual(loadedNotes[0].text, "Test 1")
        XCTAssertEqual(loadedNotes[1].text, "Test 2")
    }
}
