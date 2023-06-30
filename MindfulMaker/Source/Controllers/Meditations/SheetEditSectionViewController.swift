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
    
    var section: MeditationSection?
    var sectionNumber = 0
    
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .medium
        
        sectionLabel.text = "\(sectionNumber) Section"
        
        pickerView.delegate = self
        pickerView.dataSource = self
    }
    
    func showSheet(animated: Bool, completion: @escaping (_ section: MeditationSection?)->Void) {
        self.completion = completion
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return "\(data[row]) min"
    }
    
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        completion!(section)
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        completion!(nil)
    }
}
