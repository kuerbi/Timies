//
//  PrepareDurationViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.04.24.
//

import UIKit

class PrepareDurationViewController: SheetViewController {
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var slider: TimiesSlider!
    
    let prepareMeditationService = PrepareMeditationService()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 270
        title = "Preparation Time".localized()

        //MARK: - Setup Slider
        slider.minimumValue = 0
        slider.maximumValue = 60
        
        setSliderValue(value: Float(prepareMeditationService.duration), animated: false)
        
        //MARK: - Setup TimerView
        timerView.totalDuration = Int(slider.maximumValue)
        timerView.sectionDuration = Int(slider.maximumValue)
        timerView.timerType = .none
    }

    //MARK: - Actions
    
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        setSliderValue(value: sender.value, animated: false)
    }
    
    
    @IBAction func fineAdjustment(_ sender: UIButton) {
        var newValue = slider.value + Float(sender.tag)
        
        if newValue > slider.maximumValue {
            newValue = slider.maximumValue
        }
        
        if newValue < slider.minimumValue {
            newValue = slider.minimumValue
        }
            
        setSliderValue(value: newValue, animated: true)
    }
    
    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
        // Erhalte den Punkt, auf den geklickt wurde
        let point = gesture.location(in: slider)

        // Berechne den Wert des Sliders basierend auf dem Punkt
        let newValue = slider.minimumValue + Float(point.x / slider.frame.size.width) * (slider.maximumValue - slider.minimumValue)

        // Setze den neuen Wert des Sliders
        setSliderValue(value: newValue, animated: true)
    }
    
    private func setSliderValue(value: Float, animated: Bool) {
        let step: Float = 1
        let duration = round(value / step) * step
        
        timerView.seconds = Int(duration)
        
        slider.setValue(duration, animated: animated)
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
