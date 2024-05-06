//
//  HistoryCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit

class HistoryCell: TimiesViewCell {
    static let height: CGFloat = 112
    
    @IBOutlet weak var moodImage: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
            
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.backgroundColor = UIColor.clear
  
        layer.cornerRadius = 16.0
        layer.borderWidth = 0.0
        
        // layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = 16.0
    }
    
    public func configure(with session: MeditationSession, mood: Mood2, dateFormatter: DateFormatter) {
        let m = mood.id == 0 ? "" : " ➔ \(mood.name.localized())"
        
        dateLabel.text = dateFormatter.string(from: session.startDate)
        durationLabel.text = "\(Utils.toMinuteOrSecondsString(session.duration))\(m)"
        titleLabel.text = session.name
        
        moodImage.image = mood.id == 0 ? nil : UIImage.emojiToImage(emoji: mood.emoticon, size: moodImage.bounds.size)
        // moodLabel.text = mood.id == 0 ? "" : mood.name.localized()
    }
}
