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
    var currentTime = 0
    var totalTime = 0
    
    init(section: MeditationSection) {
        self.section = section
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        if timer == nil {
            // Direkt die erste sekunde weiter und nicht erst 1 sekunde warten.
            self.currentSeconds += 1
            meditationService.meditationDuration += 1
            meditationService.totalMeditationTimePassed += 1

            self.currentTime = self.section.duration - self.currentSeconds
            self.totalTime = meditationService.totalMeditationDuration - meditationService.totalMeditationTimePassed
            
            meditationService.totalTimeLeft = totalTime
            meditationService.currentTimeLeft = currentTime
            
            meditationService.delegate?.meditationService(meditationService, currentTimeLeft: self.currentTime, totalTimeLeft: self.totalTime)
            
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
                    self.currentTime = self.section.duration - self.currentSeconds
                    self.totalTime = meditationService.totalMeditationDuration - meditationService.totalMeditationTimePassed
                    
                    meditationService.totalTimeLeft = self.totalTime
                    meditationService.currentTimeLeft = self.currentTime
                    
                    meditationService.delegate?.meditationService(meditationService, currentTimeLeft: self.currentTime, totalTimeLeft: self.totalTime)
                    
                    if meditationService.state == .runs {
                        if self.currentSeconds < self.section.duration {
                            if !meditationService.hasSkippedCurrentSection {
                                self.currentSeconds += 1
                                meditationService.totalMeditationTimePassed += 1
                            }
                            
                            // Don't count total duration if it is pause timer
                            if self.section.type != .pause {
                                if !meditationService.hasSkippedCurrentSection {
                                    meditationService.meditationDuration += 1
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
        currentTime = 0
    }
}
