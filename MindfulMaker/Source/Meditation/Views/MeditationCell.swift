//
//  MeditationCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

final class MeditationCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var indicatorImage: UIImageView!
    @IBOutlet weak var archiveOptions: UIStackView!
    
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var unarchiveButton: UIButton!
    
    var deleteButtonWasPressed: (() -> Void) = {}
    var unarchiveButtonWasPressed: (() -> Void) = {}
    var didTapOnMeditateNow: (() -> Void)?
    
    
    var longPressedAction: ((MeditationCell) -> Void)? = nil

    var isArchivItem: Bool = false
    
    private var _meditation: Meditation!
    
    var meditation: Meditation {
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
            frame.size.height -= 2 * 6    
            super.frame = frame
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        let longPressRecognizer = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        longPressRecognizer.minimumPressDuration = 0.5
        contentView.addGestureRecognizer(longPressRecognizer)
    }
    
    @objc private func handleLongPress(_ recognizer: UILongPressGestureRecognizer) {
        if recognizer.state == .began {
            if let longPressedAction = longPressedAction {
                longPressedAction(self)
            }
        }
    }
    
    
    @IBAction private func unarchiveButtonPressed(_ sender: UIButton) {
        unarchiveButtonWasPressed()
    }
    
    
    @IBAction private func deleteButtonPressed(_ sender: UIButton) {
        deleteButtonWasPressed()
    }
    
    
    @IBAction func meditateNowButtonTapped(_ sender: UIButton) {
        didTapOnMeditateNow?()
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
        
        
        archiveOptions.isHidden = !isArchivItem
    }
    
    func setMeditation(_ meditation: Meditation) {
        self._meditation = meditation

        titleLabel.text = meditation.title
        subtitleLabel.text = meditation.reason?.title
        durationLabel.text = Utils.toMinuteOrSecondsString(meditation.totalDuration)
    }
}
