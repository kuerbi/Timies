//
//  NewOrEditSectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.06.23.
//

import UIKit

enum MeditationAction {
    case edit
    case new
}


class NewOrEditSectionSheetViewController: UIViewController, UISheetPresentationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    @IBOutlet weak var sectionLabel: UILabel!
    @IBOutlet weak var pickerView: UIPickerView!
    @IBOutlet weak var commandButton: BorderedButton!
    @IBOutlet weak var deleteSectionButton: BorderedButton!
    
    
    let data: [Int] = [1,2,3,4,5,6,7]

    var section: MeditationSection?
    var sectionNumber = 0
    var numSections = 0
    var action: MeditationAction!
        
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    init() {
        super.init(nibName: "NewOrEditSectionSheetViewController", bundle: Bundle(for: NewOrEditSectionSheetViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .medium
        
        sectionLabel.text = "Section \(sectionNumber + 1) / \(numSections)"
        
        pickerView.delegate = self
        pickerView.dataSource = self
                
        if action == .new {
            deleteSectionButton.isHidden = true
        }
    }
    
    
    @IBAction func deleteSectionButtonPressed(_ sender: UIButton) {
        if let section = section {
            MeditationCreatorService.main.delete(section: section)
            completion!(nil)
            dismiss(animated: true)
        }
    }
    
    
    @IBAction func commandButtonPressed(_ sender: BorderedButton) {
        print("JO")
    }
    
        
    func showSheet(animated: Bool, section: MeditationSection?, completion: @escaping (_ section: MeditationSection?)->Void) {
        self.completion = completion
        self.section = section
        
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
        
        // TEST
        section = MeditationSection(type: .timer, duration: 100, source: .local, path: "")
        
        completion!(section)
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TODO: RETURN THE SAME SECTION
        completion!(nil)
    }
}

class CustomSheetPresentationController: UIPresentationController {
    private var customDetents: [UISheetPresentationController.Detent]

    init(presentedViewController: UIViewController, presenting presentingViewController: UIViewController?, customDetents: [UISheetPresentationController.Detent]) {
        self.customDetents = customDetents
        super.init(presentedViewController: presentedViewController, presenting: presentingViewController)
    }

    override var frameOfPresentedViewInContainerView: CGRect {
        // Customize the presented view's frame here based on your detents
        let yOffset = containerView!.bounds.height - 300
        return CGRect(x: 0, y: yOffset, width: containerView!.bounds.width, height: 300)
    }

    // Track the currently selected detent index (you can set the default value)
    var selectedDetentIndex: Int = 0
}
