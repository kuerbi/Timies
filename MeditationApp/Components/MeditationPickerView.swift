//
//  MeditationPickerView.swift
//  MeditationApp
//
//  Created by Michael Golenia on 14.06.23.
//

import UIKit

class MeditationPickerView: UIPickerView, UIPickerViewDelegate, UIPickerViewDataSource {
    var pickerData: [String] = [String]()

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        <#code#>
    }
}
