//
//  SectionChangerTimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import UIKit

class SectionChangerTimerView: SectionChangerView {
    var timerPickerView: UIPickerView
    
    override init(section: MeditationSection) {
        timerPickerView = UIPickerView()
        
        super.init(section: section)
        
        generateTimerPickerView()

        backgroundColor = UIColor.white
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func generateTimerPickerView() {
        timerPickerView.delegate = self
        timerPickerView.dataSource = self
        addSubview(timerPickerView)
        timerPickerView.translatesAutoresizingMaskIntoConstraints = false
        timerPickerView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
        timerPickerView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
        timerPickerView.reloadAllComponents()
    }
}

extension SectionChangerTimerView: UIPickerViewDelegate {
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
       if component == 0 {
           return "A"
       } else {
           return "B"
       }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
         if component == 0 {
             print("Selected Option: \(row)")
         } else {
             print("Selected Value: \(row)")
        }
        
        // TEST
        changedValue(MeditationSection.timer(duration: 23))
     }
}

// MARK: - UIPickerViewDataSource
extension SectionChangerTimerView: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 2
    }

   func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
       if component == 0 {
           return 10
       } else {
           return 4
       }
   }

}
