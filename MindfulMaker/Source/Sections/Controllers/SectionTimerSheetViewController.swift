//
//  SectionTimerSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionTimerSheetViewController: SectionSheetViewController {
//    @IBOutlet weak var timePickerView: UIPickerView!
    @IBOutlet weak var timerView: TimerView!
    @IBOutlet weak var slider: UISlider!
    
    
    var minutes = (1...240).map { $0 }

    var selectedTime: Int = 0
    
    private func setupSlider() {
        slider.minimumValue = 0
        slider.maximumValue = K.maxTime
        slider.value = 0
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupSlider()

        preferredContentSize.height = 300.0
        
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]


        title = "Start Timer".localized()
        
        timerView.backgroundColor = .clear
        timerView.totalDuration = 100
        
        timerView.sectionDuration = 20
        

        
//        timePickerView.delegate = self
//        timePickerView.dataSource = self
//        
//        if let section = section {
//            timePickerView.selectRow((section.duration / 60) - 1, inComponent: 0, animated: false)
//        } else {
//            section = MeditationSection.timer(duration: 60)
//        }
    }
    
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        timerView.timeLeft = Int(sender.value)
    }
    
    
    @IBAction func saveTapped(_ sender: UIButton) {
        completion?(section)
        
        dismiss(animated: true)
    }
}

//// MARK: - UIPickerViewDelegate
//extension SectionTimerSheetViewController: UIPickerViewDelegate {
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//        return String(format: "x_minutes".localized(), minutes[row])
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
//        selectedTime = minutes[row]
//        section = MeditationSection.timer(duration: selectedTime * 60)
//        
//        //         if component == 0 {
//        //             selectedMin = row
//        //         } else {
//        //             selectedSec = row
//        //        }
//        //
//        //        if section.type == .timer {
//        //            section = MeditationSection.timer(duration: selectedSec + selectedMin * 60)
//        //            changedValue(section)
//        //        } else if section.type == .pause {
//        //            section = MeditationSection.pause(duration: selectedSec + selectedMin * 60)
//        //            changedValue(section)
//        //        }
//        //     }
//    }
//}
//    
//// MARK: - UIPickerViewDataSource
//extension SectionTimerSheetViewController: UIPickerViewDataSource {
//    func numberOfComponents(in pickerView: UIPickerView) -> Int {
//        return 1
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
//        minutes.count
//    }
//}
//
