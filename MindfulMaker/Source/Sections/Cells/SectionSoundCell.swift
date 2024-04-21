//
//  SectionSoundCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 21.04.24.
//

import UIKit

protocol SectionSoundDelegate {
    func play(sound: Sound?, cell: SectionSoundCell, lastCell: SectionSoundCell?)
    func stop(sound: Sound?, cell: SectionSoundCell, lastCell: SectionSoundCell?)
}

class SectionSoundCell: UITableViewCell {
    @IBOutlet weak var displayNameLabel: UILabel!
    @IBOutlet weak var checkmarkImage: UIImageView!
    @IBOutlet weak var previewButton: UIButton!
    
    static var lastCell: SectionSoundCell?
    
    var delegate: SectionSoundDelegate?
    var sound: Sound?
    
    var isSoundPlaying: Bool = false {
        didSet {
            previewButton.setImage(UIImage(systemName: isSoundPlaying ? "stop.circle" : "play.circle"), for: .normal)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        checkmarkImage.alpha = selected ? 1.0 : 0.0
        
        if selected {
            contentView.backgroundColor = UIColor.systemGreen
        } else {
            contentView.backgroundColor = K.Colors.myWhite
        }
    }
    
    func configure(with model: Sound) {
        self.sound = model
        
        displayNameLabel.text = model.displayName
    }
    
    @IBAction func previewButtonTapped(_ sender: UIButton) {
        setSelected(!isSoundPlaying, animated: true)
        
        if isSoundPlaying {
            delegate?.stop(sound: sound, cell: self, lastCell: Self.lastCell)
        } else {
            delegate?.play(sound: sound, cell: self, lastCell: Self.lastCell)
        }
        
        Self.lastCell = self
    }
}
