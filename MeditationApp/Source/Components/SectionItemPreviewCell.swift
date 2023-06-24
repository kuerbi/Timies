//
//  SectionItemPreviewCell.swift
//  MeditationApp
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class SectionItemPreviewCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
