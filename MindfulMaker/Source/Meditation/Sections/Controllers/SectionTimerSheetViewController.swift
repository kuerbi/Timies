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
                
        title = "Timer".localized()
        preferredContentSize.height = 320.0
        
        setupTimerView()
        setupSlider()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigation()
    }
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        setSliderValue(value: sender.value, animated: false)
    }
    
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        completion?(section, sectionPosition)
        dismiss(animated: true)
    }
    
    private func setSliderValue(value: Float, animated: Bool) {
        let step: Float = 60
        let duration = round(value / step) * step
        
        timerView.seconds = max(60, Int(duration))
        section = MeditationSection.timer(duration: Int(duration))
        
        slider.setValue(duration, animated: animated)
    }
    
    @IBAction func FindAdjustmentButtonTapped(_ sender: UIButton) {
        let newValue = slider.value + (Float(sender.tag) * 60)
        setSliderValue(value: newValue < 0 ? 0 : newValue, animated: true)
    }
    
    private func setupSlider() {
        slider.minimumValue = 0
        slider.maximumValue = K.maxTime
        slider.minimumTrackTintColor = timerView.strokeColor
        slider.maximumTrackTintColor = timerView.color
        
        if let duration = section?.duration {
            setSliderValue(value: Float(duration), animated: false)
        } else {
            setSliderValue(value: 0, animated: false)
        }
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        
        slider.addGestureRecognizer(tapGesture)
    }
    
    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
        // Erhalte den Punkt, auf den geklickt wurde
        let point = gesture.location(in: slider)

        // Berechne den Wert des Sliders basierend auf dem Punkt
        let newValue = slider.minimumValue + Float(point.x / slider.frame.size.width) * (slider.maximumValue - slider.minimumValue)

        // Setze den neuen Wert des Sliders
        setSliderValue(value: newValue, animated: true)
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
