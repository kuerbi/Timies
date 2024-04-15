//
//  MeditationSectionTimer.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationSectionCommandTimer: MeditationSectionCommand {
    var section: MeditationSection
    var timer: Timer?
    var currentSeconds = 0
    var timeLeftInSeconds = 0
    
    init(section: MeditationSection) {
        self.section = section
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        if timer == nil {
            self.timeLeftInSeconds = self.section.duration - self.currentSeconds
                    
            meditationService.delegate?.meditationService(meditationService, timeLeftInSeconds: self.timeLeftInSeconds)
            
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
                if !meditationService.isActive {
                    timer.invalidate()
                    self.timer = nil
                    completionHandler()
                }
                
                if meditationService.hasSkippedCurrentSection {
                    meditationService.hasSkippedCurrentSection = false
                    self.timer?.invalidate()
                    self.timer = nil

                    // TODO: Kategorien hinzufügen
                    completionHandler()
                } else {
                    self.timeLeftInSeconds = self.section.duration - self.currentSeconds
                                    
                    meditationService.delegate?.meditationService(meditationService, timeLeftInSeconds: self.timeLeftInSeconds)
                    
                    if meditationService.state == .runs {
                        if self.currentSeconds < self.section.duration {
                            if !meditationService.hasSkippedCurrentSection {
                                self.currentSeconds += 1
                            }
                            
                            // Don't count total duration if it is pause timer
                            if self.section.type != .pause {
                                if !meditationService.hasSkippedCurrentSection {
                                    meditationService.totalDuration += 1
                                }
                            }
                        } else {
                            self.timer?.invalidate()
                            self.timer = nil
    
                            completionHandler()
                        }
                    }
                }
            }
            
            timer?.fire()
        }
    }
    
    func executePreview() {
        print("Preview")
    }
    
    func stopPreview() {
        print("Stop Preview")
    }
    
    func pause() {
        timer?.invalidate()
        timer = nil
    }
    
    func resume() {
        
    }
    
    func clean() {
        timer?.invalidate()
        timer = nil
        currentSeconds = 0
        timeLeftInSeconds = 0
    }
}
