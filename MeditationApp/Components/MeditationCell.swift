//
//  MeditationCell.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

class MeditationCell: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
        print("SET SELECTED")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()

        // Customize cell's appearance
        backgroundColor = UIColor.clear
        
        contentView.layer.cornerRadius = 8.0
        contentView.layer.borderWidth = 2.0
        contentView.layer.borderColor = UIColor(named: "Positive")?.cgColor
        contentView.layer.masksToBounds = true
        contentView.layer.backgroundColor = UIColor.white.cgColor
       // contentView.layer.bounds = contentView.frame.insetBy(dx: 0.0, dy: 0.0)
        contentView.frame = contentView.frame.insetBy(dx: 0.0, dy: 6.0)
      }
}
