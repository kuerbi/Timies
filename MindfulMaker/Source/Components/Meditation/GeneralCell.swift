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
    
    
    weak var defaultTextColor: UIColor!
        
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
        var color = editing ? K.Colors.editableColor : defaultTextColor!
        
        reasonButton.setTitleColor(color, for: .normal)
        titleTextField.textColor = color
        subtitleTextField.textColor = color
        titleTextField.setPlaceholder(string: titleTextField.placeholder ?? "Foo Title", color: color)
        subtitleTextField.setPlaceholder(string: subtitleTextField.placeholder ?? "Foo Subtitle", color: color)
    }
    
    @IBAction func reasonButtonPressed(_ sender: UIButton) {
        if isEditing {
            showReasonsBox()
        }
    }
    
    func configure(with meditation: Meditation) {
        titleTextField.text = meditation.title
        subtitleTextField.text = meditation.subtitle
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
        titleTextField.setPlaceholder(string: "Title 1", color: textColor)
        subtitleTextField.setPlaceholder(string: "Subtitle 2", color: textColor)
    }
}
