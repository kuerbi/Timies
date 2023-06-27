//
//  ReasonCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import UIKit

class ReasonCell: UITableViewCell {
    @IBOutlet weak var circleImageView: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        if selected {
            circleImageView.image = UIImage(systemName: "circle.circle")
            descriptionLabel.isHidden = false
        } else {
            circleImageView.image = UIImage(systemName: "circle")
            descriptionLabel.isHidden = true
        }

        // Configure the view for the selected state
        print("SELECTED")
    }
    
}
