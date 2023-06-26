//
//  SectionItemPreviewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class SectionItemPreviewCell: UITableViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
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
        // Initialization code
                
        layer.masksToBounds = false
        layer.cornerRadius = 16.0

        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 0
        layer.masksToBounds = false

        contentView.layer.cornerRadius = 16.0
    }
    
    func applyBottomShadow() {
        layer.masksToBounds = false
        layer.cornerRadius = 16.0

        clipsToBounds = false
        layer.isOpaque = true
        layer.shouldRasterize = false

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 0
        layer.masksToBounds = false

        contentView.layer.cornerRadius = 16.0
    }
}
