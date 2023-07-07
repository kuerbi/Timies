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
        super.setEditing(editing, animated: animated)
        
        if editing {
            titleTextField.setPlaceholder(string: titleTextField.text ?? "", color: UIColor.tintColor)
            titleTextField.setTextColor(UIColor.tintColor)
            subtitleTextField.setPlaceholder(string: subtitleTextField.text ?? "", color: UIColor.tintColor)
            subtitleTextField.setTextColor(UIColor.tintColor)
            
            reasonButton.setTitleColor(UIColor.tintColor, for: .normal)
        } else {
            titleTextField.setTextColor(defaultTextColor)
            subtitleTextField.setTextColor(defaultTextColor)
            reasonButton.setTitleColor(defaultTextColor, for: .normal)
        }
    }
    
    @IBAction func reasonButtonPressed(_ sender: UIButton) {
        if isEditing {
            showReasonsBox()
        }
    }
        
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        // TODO: Show callback should return a MeditationReason Domain Object with infos about the reason
        reasonsBoxViewController.show(animated: false) {
            print("FOO")
        }
    }
    
    
    private func setupTextFields() {
        let textColor = UIColor(named: "MyBlack")!
        
        titleTextField.textColor = textColor
        subtitleTextField.textColor = textColor
        titleTextField.setPlaceholder(string: "Title", color: textColor)
        subtitleTextField.setPlaceholder(string: "Subtitle", color: textColor)
    }
}
