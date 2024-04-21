//
//  SectionTimerSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionTimerSheetViewController: SectionSheetViewController {
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var slider: UISlider!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Start Timer".localized()
        preferredContentSize.height = 300.0
        
        setupTimerView()
        setupSlider()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        completion?(section)
    }
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        let step: Float = 30
        let duration = round(sender.value / step) * step
        
        timerView.seconds = Int(duration)
        section = MeditationSection.timer(duration: Int(duration))
        
        sender.value = duration
    }
    
    private func setupSlider() {
        slider.minimumValue = 0
        slider.maximumValue = K.maxTime
        slider.minimumTrackTintColor = timerView.strokeColor
        
        if let duration = section?.duration {
            slider.value = Float(duration)
        }
    }
    
    private func setupTimerView() {
        timerView.totalDuration = Int(K.maxTime)
        timerView.sectionDuration = Int(K.maxTime)
        timerView.timerType = nil
        
        if let section = section {
            timerView.seconds = section.duration
        }
    }
}
