////
////  SectionChangerSoundView.swift
////  MindfulMaker
////
////  Created by Michael Golenia on 03.07.23.
////
//
//import UIKit
//
//final class SectionChangerSoundView: SectionChangerView {
//    var pickerView: UIPickerView
//    
//    var soundNames: [String]
//    
//    var selectedItem: String = ""
//    
//    var repository: AudioRepository
//    
//    init(section: MeditationSection, repository: AudioRepository) {
//        pickerView = UIPickerView()
//        
//        self.repository = repository
//        
//        soundNames = repository.getSoundNames()
//
//        super.init(section: section)
//        
//        setupPickerView()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    override func layoutSubviews() {
//        super.layoutSubviews()
//            
//        // TODO:
//        let row = soundNames.firstIndex(of: section.ressource) ?? 0
//        
//        pickerView.selectRow(row, inComponent: 0, animated: false)
//
//        section = MeditationSection.sound(ressource: soundNames[row], source: .local)
//        
//        changedValue(section)
//    }
//    
//    private func setupPickerView() {
//        pickerView.delegate = self
//        pickerView.dataSource = self
//        addSubview(pickerView)
//        
//        pickerView.translatesAutoresizingMaskIntoConstraints = false
//        pickerView.centerXAnchor.constraint(equalTo: centerXAnchor).isActive = true
//        pickerView.centerYAnchor.constraint(equalTo: centerYAnchor).isActive = true
//        pickerView.reloadAllComponents()
//    }
//}
//
//extension SectionChangerSoundView: UIPickerViewDelegate {
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//       return soundNames[row]
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
//        selectedItem = soundNames[row]
//        
//        section = MeditationSection.sound(ressource: selectedItem, source: .local)
//        changedValue(section)
//     }
//}
//
//// MARK: - UIPickerViewDataSource
//extension SectionChangerSoundView: UIPickerViewDataSource {
//    func numberOfComponents(in pickerView: UIPickerView) -> Int {
//        return 1
//    }
//
//   func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
//       return soundNames.count
//   }
//
//}
