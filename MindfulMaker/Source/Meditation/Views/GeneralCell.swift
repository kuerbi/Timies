//
//  GeneralCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.07.23.
//

import UIKit

class GeneralCell: UITableViewCell {    
    @IBOutlet weak var titleTextField: UITextField!
    // @IBOutlet weak var reasonButton: UIButton!
    
    var defaultTextColor: UIColor!
    
    var myIsEditing = false
    
    var storedText: String?
    
    var meditation: Meditation?
                    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
        layer.masksToBounds = false
        layer.cornerRadius = 16.0
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = 16.0
        
        defaultTextColor = titleTextField.textColor
        
        setupTextFields()
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        print(#function)
        
        let color = editing ? K.Colors.editableColor : defaultTextColor!
        
        myIsEditing = editing
        
        titleTextField.isUserInteractionEnabled = editing
        titleTextField.clearsOnBeginEditing = true
        titleTextField.textColor = color
        titleTextField.setPlaceholder(string: titleTextField.placeholder ?? "", color: color.withAlphaComponent(0.6))
        
        // reasonButton.setTitleColor(color, for: .normal)

    }
    
//    @IBAction func reasonButtonPressed(_ sender: UIButton) {
//        if myIsEditing {
//            showReasonsBox()
//        }
//    }
 
    func configure(with meditation: Meditation) {
        self.meditation = meditation
                
        titleTextField.text = meditation.title
        titleTextField.placeholder = meditation.title
       // reasonButton.setText(meditation.reason?.title)
    }
    
//    private func showReasonsBox() {
//        let reasonsBoxViewController = ReasonsBoxViewController()
//        
//        reasonsBoxViewController.show(animated: false) { reason in
//        let reasonText = reason?.title ?? "No Reason"
//            
//           self.reasonButton.setText(reasonText)
//            
//            self.meditation?.reason = reason
//        }
//    }
    
    private func setupTextFields() {
        titleTextField.textColor = defaultTextColor
        titleTextField.delegate = self
    }
}

extension GeneralCell: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if ((textField.text?.isEmpty) != nil) {
            textField.text = storedText
        }

        textField.resignFirstResponder()
        return true
    }
    
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        storedText = textField.text
        textField.text = ""
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        guard let text = textField.text else { return }
        
        if (text.isEmpty) {
            textField.text = storedText
        } else {
            storedText = text
        }
        
        // Update Meditation Title
        meditation?.title = text
        
        // Update the placeholder
        textField.placeholder = text
        
        textField.resignFirstResponder()
    }

    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let newText = (currentText as NSString).replacingCharacters(in: range, with: string)

        storedText = newText
        meditation?.title = newText

        return newText.count <= 30
    }
}
