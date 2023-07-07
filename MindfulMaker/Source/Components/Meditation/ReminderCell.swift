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
        
        editButton.isHidden = true
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        
    }
}
