//
//  ReminderCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 26.06.23.
//

import UIKit

final class ReminderCell: UITableViewCell {
    static let identifier = "ReminderCell"
    
    @IBOutlet weak var editButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    var defaultColor: UIColor!
    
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
        
        editButton.isHidden = false
        
        editButton.tintColor = K.Colors.editableColor
        
        defaultColor = messageLabel.textColor
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        messageLabel.textColor = editing ? K.Colors.editableColor : defaultColor
        editButton.isHidden = !editing
        
        print("H#")
    }
}
