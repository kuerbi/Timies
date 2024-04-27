//
//  MeditationCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

final class MeditationCell: ButtonCell {
    static let height: CGFloat = 100
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var indicatorImage: UIImageView!
    @IBOutlet weak var archiveOptions: UIStackView!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var unarchiveButton: UIButton!
    @IBOutlet weak var startMeditationButton: UIButton!
    
    var deleteButtonWasPressed: (() -> Void) = {}
    var unarchiveButtonWasPressed: (() -> Void) = {}
    var didTapOnGong: (() -> Void)?

    var isArchivItem: Bool = false {
        didSet {
            self.startMeditationButton.isHidden = isArchivItem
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
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        print(selected)
    }
    
    @IBAction private func unarchiveButtonPressed(_ sender: UIButton) {
        unarchiveButtonWasPressed()
    }
    
    
    @IBAction private func deleteButtonPressed(_ sender: UIButton) {
        deleteButtonWasPressed()
    }
    
        
    @IBAction func editMeditationTouchUpInside(_ sender: UIButton) {
        didTapOnGong?()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        layer.cornerRadius = 16.0
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.layer.cornerRadius = K.cornerRadius
        
        archiveOptions.isHidden = !isArchivItem
    }
    
    func configure(with meditation: Meditation) {
        titleLabel.text = meditation.title
        subtitleLabel.text = meditation.reason?.title
        durationLabel.text = Utils.toMinuteOrSecondsString(meditation.totalDuration)
    }
}
