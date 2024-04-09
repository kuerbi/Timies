//
//  HistoryCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit

class HistoryCell: UITableViewCell {
    static let height: CGFloat = 112
    
    @IBOutlet weak var moodImage: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    
    override var frame: CGRect {
        get {
            return super.frame
        }
        set (newFrame) {
            var frame = newFrame
            frame.origin.y += 6
            frame.origin.x += 5
            frame.size.height -= 2 * 6
            frame.size.width -= 10
            super.frame = frame
        }
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.backgroundColor = UIColor.clear
  
        layer.cornerRadius = 16.0
        layer.borderWidth = 0.0
        
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = 16.0
    }
    
    public func configure(with session: MeditationSession, dateFormatter: DateFormatter) {
        dateLabel.text = dateFormatter.string(from: session.startDate)
        durationLabel.text = Utils.toMinuteOrSecondsString(session.duration)
        titleLabel.text = session.name
        
        switch session.mood {
            case .unknown:
                moodImage.image = nil
            case .okay:
                moodImage.image = UIImage(named: "mood-okay")
            case .good:
                moodImage.image = UIImage(named: "mood-good")
            case .happy:
                moodImage.image = UIImage(named: "mood-happy")
            case .veryhappy:
                moodImage.image = UIImage(named: "mood-very_happy")
        }
    }
}
