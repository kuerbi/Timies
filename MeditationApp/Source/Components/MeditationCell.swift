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

        backgroundColor = .clear
        
        layer.masksToBounds = false
        layer.cornerRadius = 16.0
        layer.borderWidth = 2.0
        layer.borderColor = isSelected ? UIColor(named: "PositiveGradient")?.cgColor : UIColor.clear.cgColor
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        layer.shadowOpacity = 0.45
        layer.shadowRadius = 4
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowColor = UIColor.black.cgColor
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 16.0
    }
    
    func setMeditationObject(_ meditationObject: MeditationObject) {
        self._meditationObject = meditationObject

        titleLabel.text = meditationObject.title
        subtitleLabel.text = meditationObject.subtitle
        durationLabel.text = Utils.toMinuteOrSecondsString(meditationObject.duration())
    }
}
