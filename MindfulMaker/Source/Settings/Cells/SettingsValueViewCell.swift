//
//  SettingsViewCell.swift
//  Study Effect
//
//  Created by Michael Golenia on 15.12.23.
//

import UIKit

struct SettingsValueOption {
    let title: String?
    let value: String?
    let handler: (() -> Void)
}

class SettingsValueViewCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }
    
    func configure(with model: SettingsValueOption) {
        titleLabel.text = model.title?.localized()
        valueLabel.text = model.value?.localized()
    }
}
