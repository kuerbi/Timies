//
//  ReasonCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import UIKit

final class ReasonCell: UITableViewCell {
    static let identifier = "ReasonCell"
    
    @IBOutlet weak var circleImageView: UIImageView!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    var reason: ReasonsWithSelectable!
                
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

//    override func setSelected(_ selected: Bool, animated: Bool) {
//        t = !t
//
//        super.setSelected(selected, animated: animated)
//
//        self.selected(t)
//    }
    
    func selected(_ yes: Bool) {
        descriptionLabel.isHidden = !yes
        circleImageView.image = UIImage(systemName: yes ? "checkmark.circle.fill" : "circle")
    }
    
    func configure(with reason: ReasonsWithSelectable) {
        self.reason = reason
        
        titleLabel.text = reason.title
        descriptionLabel.text = reason.description
        selected(reason.isSelected)
    }
}
