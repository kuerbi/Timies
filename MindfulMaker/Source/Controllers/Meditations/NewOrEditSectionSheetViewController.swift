//
//  NewOrEditSectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.06.23.
//

import UIKit

class NewOrEditSectionSheetViewController: UIViewController, UISheetPresentationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    
    @IBOutlet weak var sectionLabel: UILabel!
    @IBOutlet weak var pickerView: UIPickerView!
    
    let data: [Int] = [1,2,3,4,5,6,7]


    var section: MeditationSection?
    var sectionNumber = 0
    var numSections = 0
    
    private var isNewSection: Bool = false
    
    var completion: ((_ section: MeditationSection?, _ newSection: Bool) -> Void)?
    
    init() {
        super.init(nibName: "NewOrEditSectionSheetViewController", bundle: Bundle(for: NewOrEditSectionSheetViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.large()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .large
        
        sectionLabel.text = "Section \(sectionNumber + 1) / \(numSections)"
        
        pickerView.delegate = self
        pickerView.dataSource = self
    }
        
    func showSheet(animated: Bool, isNewSection: Bool, completion: @escaping (_ section: MeditationSection?, _ newSection: Bool)->Void) {
        self.completion = completion
        self.isNewSection = isNewSection
        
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
        completion!(section, self.isNewSection)
    }
    
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        completion!(nil, self.isNewSection)
    }
}
