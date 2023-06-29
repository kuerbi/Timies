//
//  MeditationCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

class MeditationCell: UITableViewCell {
    static let identifier = "MeditationCell"

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var indicatorImage: UIImageView!
    
    var longPressedAction: ((MeditationCell) -> Void)? = nil

    private var _meditation: Meditation?
    
    var meditation: Meditation? {
        get {
            return _meditation
        }
    }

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

    override func layoutSubviews() {
        super.layoutSubviews()
        
        layer.masksToBounds = false
        layer.cornerRadius = 16.0
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = 16.0
    }
    
    func setMeditation(_ meditation: Meditation) {
        self._meditation = meditation

        titleLabel.text = meditation.title
        subtitleLabel.text = meditation.subtitle
        durationLabel.text = Utils.toMinuteOrSecondsString(meditation.totalDuration)
    }
}
