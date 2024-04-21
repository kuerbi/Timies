//
//  SectionSoundCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import UIKit

class SectionSoundCell: UITableViewCell {
    @IBOutlet weak var displayNameLabel: UILabel!
    @IBOutlet weak var checkmarkImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        checkmarkImage.alpha = selected ? 1.0 : 0.0
    }
    
    func configure(with model: Sound) {
        displayNameLabel.text = model.displayName
    }
}
