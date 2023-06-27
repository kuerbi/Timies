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
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var descriptionStack: UIStackView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        if selected {
            circleImageView.image = UIImage(systemName: "checkmark.circle.fill")
            descriptionStack.isHidden = false
        } else {
            circleImageView.image = UIImage(systemName: "circle")
            descriptionStack.isHidden = true
        }
    }
    
}
