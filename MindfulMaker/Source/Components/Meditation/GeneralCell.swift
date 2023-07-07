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
        
        setupTextFields()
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
        let font = UIFont.systemFont(ofSize: 16.0)
        
        let textColor = UIColor(named: "MyBlack")!
        
        let attributes: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: textColor
        ]
        
        let titleAttributedString: NSAttributedString = NSAttributedString(
            string: "Title",
            attributes: attributes
        )
        
        let subtitleAttributedString: NSAttributedString = NSAttributedString(
            string: "Subtitle",
            attributes: attributes
        )
        
        titleTextField.textColor = textColor
        subtitleTextField.textColor = textColor
        titleTextField.attributedPlaceholder = titleAttributedString
        subtitleTextField.attributedPlaceholder = subtitleAttributedString
    }
}
