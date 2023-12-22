//
//  SettingsViewCell.swift
//  Study Effect
//
//  Created by Michael Golenia on 15.12.23.
//

import UIKit

struct SettingsLinkOption {
    let title: String
    let handler: (() -> Void)
}

class SettingsLinkViewCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func configure(with model: SettingsLinkOption) {
        titleLabel.text = model.title.localized()
    }
}
