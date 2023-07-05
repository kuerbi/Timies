//
//  SettingsCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit

class SettingsCell: UITableViewCell {
    
    @IBOutlet weak var titleLabel: UILabel!
    
    static let identifier = "SettingsCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        accessoryType = .disclosureIndicator
    }

    public func configure(with model: SettingsOption) {
        titleLabel.text = model.title
    }
}
