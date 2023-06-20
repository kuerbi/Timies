//
//  NotificationManager.swift
//  MeditationApp
//
//  Created by Michael Golenia on 20.06.23.
//

import Foundation
import UserNotifications

class NotificationManager {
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
    
    func removePauseNotification() {
        UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: [pauseIdentifier])
    }
}
