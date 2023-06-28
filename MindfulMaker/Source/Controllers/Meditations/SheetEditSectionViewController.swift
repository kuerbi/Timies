//
//  SheetEditSectionViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

class SheetEditSectionViewController: UIViewController, UISheetPresentationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    
    let data: [Int] = [1,2,3,4,5,6,7]

    
    @IBOutlet weak var pickerView: UIPickerView!
    
    
    @IBOutlet weak var sectionLabel: UILabel!
    
    var section: MeditationSectionObject?

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            return "\(data[row]) min"
        }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.large()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .large
        
        pickerView.delegate = self
        pickerView.dataSource = self
    }
    
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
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
