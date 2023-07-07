//
//  StatsCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 25.06.23.
//

import UIKit

class StatsCell: UITableViewCell {
    static let identifier = "StatsCell"
    
    @IBOutlet weak var lastMeditatedLabel: UILabel!
    @IBOutlet weak var sessionLabel: UILabel!
    @IBOutlet weak var totalMeditationTimeLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        layer.masksToBounds = false
        layer.cornerRadius = 16.0
        
        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false
        
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 16.0
    }
    
    public func configure(with stats: MeditationStats) {
        lastMeditatedLabel.text = stats.lastMeditatedValue
        sessionLabel.text = stats.sessionValue
        totalMeditationTimeLabel.text = stats.totalMeditationTimeValue
    }
}
