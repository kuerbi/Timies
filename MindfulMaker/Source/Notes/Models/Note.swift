//
//  Note.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 13.04.24.
//

import Foundation

struct Note {
    static let lineHeight = 19.09375
    
    let id: String
    let date: Date?
    let text: String?
    
    init(id: String = UUID().uuidString, date: Date?, text: String?) {
        self.id = id
        self.date = date
        self.text = text
    }
    
    static func newNote() -> Note {
        return Note(date: Date(), text: "")
    }
    
    /// Get a copy of the note with different text
    func copyWithText(text: String) -> Note {
        return Note(id: self.id, date: self.date, text: text)
    }
    
    func toObject() -> NoteObject? {
        guard let text = text else { return nil }
        
        let object = NoteObject()
        object.id = id
        object.date = date
        object.text = text
        return object
    }
    
    func calcHeight() -> CGFloat {
        guard let text = text else { return Self.lineHeight }
        
        let height = 70.0 + (CGFloat(text.components(separatedBy: .newlines).count) * Self.lineHeight)
                
        return height
    }
    
    func isEmpty() -> Bool {
        guard let text = text else { return true }
        
        return text.isEmpty
    }
}
