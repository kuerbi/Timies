//
//  Date+Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.04.24.
//

import Foundation

extension Date {
    var dayOfYear: Int? {
       let calendar = Calendar.current
       return calendar.ordinality(of: .day, in: .year, for: self)
    }
    
    var asTimeString: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm"
        return dateFormatter.string(from: self)
    }
    
    var asDateString: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "date_history_format".localized()
        return dateFormatter.string(from: self)
    }
    
    var isToday: Bool {
        let calendar = Calendar.current
        return calendar.isDateInToday(self)
    }
    
    static func date(day: Int, month: Int, year: Int) -> Self? {
        var dateComponents = DateComponents()
        dateComponents.hour = 9
        dateComponents.minute = 0
        dateComponents.year = year
        dateComponents.month = month
        dateComponents.day = day

        let calendar = Calendar.current
        
        if let dateObject = calendar.date(from: dateComponents) {
            return dateObject
        } else {
            return nil
        }
    }
    
    func addDays(_ n: Int) -> Date {
        let calendar = Calendar.current
        return calendar.date(byAdding: .day, value: n, to: self)!
    }
}
