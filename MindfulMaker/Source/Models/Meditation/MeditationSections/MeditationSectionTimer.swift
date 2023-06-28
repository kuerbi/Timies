//
//  MeditationSectionTimer.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation

class MeditationSectionTimer: MeditationSection {
    var description: String = "Show Timer"
    
    var value: String {
        return Utils.toMinuteOrSecondsString(duration)
    }
    
    let type: SectionType = .timer
    
    var duration: Seconds = 0
    
    var timer: Timer?
    
    var currentSeconds = 0
    
    var timeLeftInSeconds = 0
    
    init(duration: Seconds) {
        self.duration = duration
    }
    
    func execute(_ meditationService: MeditationService, completionHandler: @escaping ()->Void) {
        if timer == nil {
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

                    completionHandler()
                } else {
                    self.timeLeftInSeconds = self.duration - self.currentSeconds
                
                    meditationService.delegate?.meditation(meditationService, timeLeftInSeconds: self.timeLeftInSeconds)
                    
                    if meditationService.state == .runs {
                        if self.currentSeconds < self.duration {
                            if !meditationService.hasSkippedCurrentSection {
                                self.currentSeconds += 1
                            }
                            
                            // Don't count the prepare time as meditation duration
                            if meditationService.currentSectionNumber != 0 {
                                if !meditationService.hasSkippedCurrentSection {
                                    meditationService._totalDuration += 1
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
