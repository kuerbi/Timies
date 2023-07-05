//
//  SettingsCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit

final class SettingsCell: UITableViewCell {
    static let identifier = "SettingsCell"

    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        accessoryType = .disclosureIndicator
    }

    public func configure(with model: SettingsOption) {
        titleLabel.text = model.title
    }
}
