//
//  MeditationCell.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

class MeditationCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var indicatorImage: UIImageView!
    
    override var frame: CGRect {
        get {
            return super.frame
        }
        set (newFrame) {
            var frame = newFrame
            frame.origin.y += 4
            frame.size.height -= 2 * 4
            super.frame = frame
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        indicatorImage.alpha = 0.0
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
        indicatorImage.alpha = selected ? 1.0 : 0.0
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()

        // Customize cell's appearance
        backgroundColor = UIColor.clear
        
        layer.cornerRadius = 16.0
        layer.borderWidth = 2.0
        layer.borderColor = isSelected ? UIColor(named: "Positive")?.cgColor : UIColor.clear.cgColor
        layer.masksToBounds = true
        
    }
    
    func setData(_ data: MeditationObject) {
        titleLabel.text = data.title
        subtitleLabel.text = data.subtitle
        durationLabel.text = Utils.toMinuteOrSecondsString(data.duration())
    }
}
