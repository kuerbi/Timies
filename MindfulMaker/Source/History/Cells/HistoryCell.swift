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
    
    @IBOutlet weak var moodLabel: UILabel!
    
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
                moodLabel.text = ""
            case .okay:
                moodImage.image = UIImage(named: "mood-okay")
                moodLabel.text = "Okay".localized()
            case .good:
                moodImage.image = UIImage(named: "mood-good")
                moodLabel.text = "Good".localized()

            case .happy:
                moodImage.image = UIImage(named: "mood-happy")
                moodLabel.text = "Happy".localized()

            case .veryhappy:
                moodImage.image = UIImage(named: "mood-very_happy")
                moodLabel.text = "Very Happy".localized()

            case .calm:
                moodImage.image = UIImage.emojiToImage(emoji: "🧘‍♂️", size: moodImage.bounds.size)
                moodLabel.text = "Calm".localized()

            case .connected:
                moodImage.image = UIImage.emojiToImage(emoji: "🌐", size: moodImage.bounds.size)
                moodLabel.text = "Connected".localized()

            case .energized:
                moodImage.image = UIImage.emojiToImage(emoji: "💪", size: moodImage.bounds.size)
                moodLabel.text = "Energized".localized()

            case .excited:
                moodImage.image = UIImage.emojiToImage(emoji: "🎉", size: moodImage.bounds.size)
                moodLabel.text = "Excited".localized()

            case .fulfilled:
                moodImage.image = UIImage.emojiToImage(emoji: "😇", size: moodImage.bounds.size)
                moodLabel.text = "Fulfilled".localized()

            case .grateful:
                moodImage.image = UIImage.emojiToImage(emoji: "🙏", size: moodImage.bounds.size)
                moodLabel.text = "Grateful".localized()

            case .newhappy:
                moodImage.image = UIImage.emojiToImage(emoji: "😊", size: moodImage.bounds.size)
                moodLabel.text = "Happy".localized()

            case .inspired:
                moodImage.image = UIImage.emojiToImage(emoji: "💡", size: moodImage.bounds.size)
                moodLabel.text = "Inspired".localized()

            case .peaceful:
                moodImage.image = UIImage.emojiToImage(emoji: "☮️", size: moodImage.bounds.size)
               moodLabel.text = "Peaceful".localized()
            
            case .relaxed:
                moodImage.image = UIImage.emojiToImage(emoji: "😌", size: moodImage.bounds.size)
                moodLabel.text = "Relaxed".localized()

            case .reflective:
                moodImage.image = UIImage.emojiToImage(emoji: "🤔", size: moodImage.bounds.size)
                moodLabel.text = "Reflective".localized()

            case .serene:
                moodImage.image = UIImage.emojiToImage(emoji: "🌿", size: moodImage.bounds.size)
                moodLabel.text = "Serene".localized()

            default:
                moodImage.image = UIImage(named: "mood-very_happy")
                moodLabel.text = "Very Happy".localized()

        }
    }
}
