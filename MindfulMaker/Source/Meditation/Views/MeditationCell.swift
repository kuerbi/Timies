//
//  MeditationCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

final class MeditationCell: UITableViewCell {
    static let height: CGFloat = 100
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var indicatorImage: UIImageView!
    @IBOutlet weak var archiveOptions: UIStackView!
    
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var unarchiveButton: UIButton!
    @IBOutlet weak var editMeditationButton: UIButton!
    
    var deleteButtonWasPressed: (() -> Void) = {}
    var unarchiveButtonWasPressed: (() -> Void) = {}
    var didTapOnMeditationEdit: (() -> Void)?

    var isArchivItem: Bool = false {
        didSet {
            self.editMeditationButton.isHidden = isArchivItem
        }
    }
    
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
        
    }
    
    
    @IBAction private func unarchiveButtonPressed(_ sender: UIButton) {
        unarchiveButtonWasPressed()
    }
    
    
    @IBAction private func deleteButtonPressed(_ sender: UIButton) {
        deleteButtonWasPressed()
    }
    
        
    @IBAction func editMeditationTouchUpInside(_ sender: UIButton) {
        didTapOnMeditationEdit?()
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
