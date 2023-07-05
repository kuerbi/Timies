//
//  NotificationManager.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import UserNotifications

final class NotificationManager {
    let pauseIdentifier = "PauseIdentifier"
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { (granted, error) in
              if granted {
                 // print("Notification authorization granted")
              } else {
                //  print("Notification authorization denied")
              }
        }
    }
    
    func scheduleNotification(timeInterval: TimeInterval?, title: String, body: String, identifier: String) {        
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let trigger = timeInterval != nil ? UNTimeIntervalNotificationTrigger(timeInterval: timeInterval!, repeats: false) : nil
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { (error) in
            if let error = error {
                print("Error scheduling notification: \(error.localizedDescription)")
            } else {
              //  print("Notification scheduled")
            }
        }
    }
    
    func showPauseNotification() {
        scheduleNotification(timeInterval: 1, title: "Meditation Paused", body: "Tap here to continue your meditation.", identifier: pauseIdentifier)
    }
    
    // TODO: Der Benutzer soll für jede Meditation einen Reminder einstellen können. Wenn er dann auf diese Notification tippt soll A: Die Meditation gestartet werden wenn er auf die Notification tipps oder B: Wenn "Autostart Meditation aus ist" dann soll die Meditation in der liste ausgewählt sein wenn man die App öffnet
    
    func scheduleMeditationNotification(hour: Int, minute: Int, weekday: Int = 0)  {
        let content = UNMutableNotificationContent()
        
        content.title = "Notification Title"
        content.body = "Notification Body"
        content.sound = UNNotificationSound.default
    
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        dateComponents.weekday = weekday
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

        // Create a notification request with the content and trigger
        let request = UNNotificationRequest(identifier: "DailyNotification", content: content, trigger: trigger)

        // Schedule the notification
        UNUserNotificationCenter.current().add(request) { (error) in
            if let error = error {
                print("Error scheduling notification: \(error.localizedDescription)")
            } else {
                print("Notification scheduled successfully")
            }
        }
    }

    
    func removePauseNotification() {
        UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: [pauseIdentifier])
    }
}
