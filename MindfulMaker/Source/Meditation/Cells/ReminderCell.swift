//
//  ReminderCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 26.06.23.
//

import UIKit

final class ReminderCell: UITableViewCell {    
    @IBOutlet weak var editButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    var defaultColor: UIColor!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        layer.masksToBounds = false
        layer.cornerRadius = K.cornerRadius
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        // layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = K.cornerRadius
        
        editButton.isHidden = false
        
        editButton.tintColor = K.Colors.editableColor
        
        defaultColor = messageLabel.textColor
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        messageLabel.textColor = editing ? K.Colors.editableColor : defaultColor
        editButton.isHidden = !editing
    }
}
