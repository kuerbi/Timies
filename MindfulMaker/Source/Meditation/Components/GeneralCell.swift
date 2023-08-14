//
//  GeneralCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.07.23.
//

import UIKit

class GeneralCell: UITableViewCell {
    static let identifier = "GeneralCell"
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var subtitleTextField: UITextField!
    @IBOutlet weak var reasonButton: UIButton!
    
    var defaultTextColor: UIColor!
    
    var myIsEditing = false
    
    var storedText: String?
        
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
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 16.0
        
        defaultTextColor = titleTextField.textColor
        
        setupTextFields()
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        let color = editing ? K.Colors.editableColor : defaultTextColor!
        
        myIsEditing = editing
        
        titleTextField.isUserInteractionEnabled = editing
        subtitleTextField.isUserInteractionEnabled = editing
        reasonButton.setTitleColor(color, for: .normal)
        titleTextField.textColor = color
        subtitleTextField.textColor = color
        titleTextField.setPlaceholder(string: titleTextField.placeholder ?? "", color: color.withAlphaComponent(0.6))
        subtitleTextField.setPlaceholder(string: subtitleTextField.placeholder ?? "", color: color.withAlphaComponent(0.6))
    }
    
    @IBAction func reasonButtonPressed(_ sender: UIButton) {
        if myIsEditing {
            showReasonsBox()
        }
    }
    
    func configure(with meditation: Meditation) {
        if meditation.hasUserTitle {
            
        }
        
        titleTextField.text = meditation.title
        subtitleTextField.text = meditation.subtitle
        
        titleTextField.placeholder = meditation.title
        subtitleTextField.placeholder = meditation.subtitle
    }
        
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        
        reasonsBoxViewController.show(animated: false) { reason in
            self.reasonButton.setText(reason?.title ?? "No Reason")
            
        }
    }
    
    private func setupTextFields() {
        titleTextField.textColor = defaultTextColor
        titleTextField.delegate = self

        subtitleTextField.textColor = defaultTextColor
        subtitleTextField.delegate = self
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

    func textFieldDidBeginEditing(_ textField: UITextField) {
        storedText = textField.text
        textField.text = ""
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        if ((textField.text?.isEmpty) != nil) {
            textField.text = storedText
        }

        textField.resignFirstResponder()
    }

    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentText = textField.text ?? ""
        let newText = (currentText as NSString).replacingCharacters(in: range, with: string)

        storedText = newText
        
        let maxLength = 30

        return newText.count <= maxLength
    }
}
