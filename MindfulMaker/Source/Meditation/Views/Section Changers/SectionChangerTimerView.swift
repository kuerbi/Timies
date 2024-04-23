////
////  SectionChangerTimerView.swift
////  MindfulMaker
////
////  Created by Michael Golenia on 03.07.23.
////
//
//import UIKit
//
//final class SectionChangerTimerView: SectionChangerView {
//    var timerPickerView: UIPickerView
//    var seconds: [Int]
//    var minutes: [Int]
//    
//    var selectedMin: Int = 0
//    var selectedSec: Int = 0
//    
//    private static func generateArray() -> [Int] {
//        var a: [Int] = []
//        
//        for i in 0...59 {
//            a.append(i)
//        }
//        
//        return a
//    }
//    
//    override init(section: MeditationSection) {
//        timerPickerView = UIPickerView()
//        seconds = Self.generateArray()
//        minutes = Self.generateArray()
//
//        super.init(section: section)
//        
//        generateTimerPickerView()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    override func layoutSubviews() {
//        super.layoutSubviews()
//        
//        selectedMin = Utils.durationInMinutes(section.duration)
//        selectedSec = Utils.durationInSeconds(section.duration)
//       
//        timerPickerView.selectRow(selectedMin, inComponent: 0, animated: false)
//        timerPickerView.selectRow(selectedSec, inComponent: 1, animated: false)
//        
//        changedValue(section)
//    }
//    
//    private func generateTimerPickerView() {
//        timerPickerView.delegate = self
//        timerPickerView.dataSource = self
//        addSubview(timerPickerView)
//        timerPickerView.translatesAutoresizingMaskIntoConstraints = false
//        timerPickerView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
//        timerPickerView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
//        timerPickerView.reloadAllComponents()
//    }
//}
//
//extension SectionChangerTimerView: UIPickerViewDelegate {
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//       if component == 0 {
//           return String(format: "x_min".localized(), minutes[row])
//       } else {
//           return String(format: "x_sec".localized(), seconds[row])
//       }
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
//         if component == 0 {
//             selectedMin = row
//         } else {
//             selectedSec = row
//        }
//        
//        if section.type == .timer {
//            section = MeditationSection.timer(duration: selectedSec + selectedMin * 60)
//            changedValue(section)
//        } else if section.type == .pause {
//            section = MeditationSection.pause(duration: selectedSec + selectedMin * 60)
//            changedValue(section)
//        }
//     }
//}
//
//// MARK: - UIPickerViewDataSource
//extension SectionChangerTimerView: UIPickerViewDataSource {
//    func numberOfComponents(in pickerView: UIPickerView) -> Int {
//        return 2
//    }
//
//   func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
//       if component == 0 {
//           return minutes.count
//       } else {
//           return seconds.count
//       }
//   }
//
//}
