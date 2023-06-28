//
//  SheetEditSectionViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

class SheetEditSectionViewController: UIViewController, UISheetPresentationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    
    let data = ["Option 1", "Option 2", "Option 3", "Option 4", "Option 5"]

    
    @IBOutlet weak var pickerView: UIPickerView!
    

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            return data[row] // Title for each row
        }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .medium
        
        pickerView.delegate = self
        pickerView.dataSource = self
    }
    
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        print("TODO SAVE SECTION")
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
