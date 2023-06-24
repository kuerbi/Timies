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
    
    var longPressedAction: ((MeditationCell) -> Void)? = nil

    private var _meditationObject: MeditationObject?
    
    var meditationObject: MeditationObject? {
        get {
            return _meditationObject
        }
    }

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
        
        indicatorImage.alpha = 0.0
        
        let longPressRecognizer = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        longPressRecognizer.minimumPressDuration = 0.5
        contentView.addGestureRecognizer(longPressRecognizer)
    }
    
    @objc func handleLongPress(_ recognizer: UILongPressGestureRecognizer) {
        if recognizer.state == .began {
            if let longPressedAction = longPressedAction {
                longPressedAction(self)
            }
        }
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
    
    func setMeditationObject(_ meditationObject: MeditationObject) {
        self._meditationObject = meditationObject

        titleLabel.text = meditationObject.title
        subtitleLabel.text = meditationObject.subtitle
        durationLabel.text = Utils.toMinuteOrSecondsString(meditationObject.duration())
    }
}
