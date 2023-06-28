//
//  HistoryCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit

class HistoryCell: UITableViewCell {
    static let identifier = "HistoryCell"
    
    @IBOutlet weak var moodImage: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    
    override var frame: CGRect {
        get {
            return super.frame
        }
        set (newFrame) {
            var frame =  newFrame
            frame.origin.y += 4
            frame.size.height -= 2 * 4
            super.frame = frame
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.backgroundColor = UIColor.clear
    
        backgroundColor = UIColor(named: "MyWhite")
        
        layer.cornerRadius = 16.0
        layer.borderWidth = 0.0
        layer.borderColor = UIColor(named: "MyBlack")?.cgColor
        layer.masksToBounds = true
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 0
        layer.masksToBounds = false
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 16.0
        
    }
}
