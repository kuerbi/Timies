//
//  SettingsSwitchViewCell.swift
//  Study Effect
//
//  Created by Michael Golenia on 15.12.23.
//

import UIKit

struct SettingsSwitchOption {
    let title: String
    var isOn: Bool
    let handler: ((_ on: Bool) -> Void)
}

class SettingsSwitchViewCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var settingsSwitch: UISwitch!
    
    var handler: ((_ on: Bool) -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        selectionStyle = .none
    }
    
    func configure(with model: SettingsSwitchOption) {
        titleLabel.text = model.title.localized()
        settingsSwitch.isOn = model.isOn
        handler = model.handler
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
        handler?(sender.isOn)
    }
}
