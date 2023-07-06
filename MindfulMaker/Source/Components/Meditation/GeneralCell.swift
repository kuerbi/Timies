//
//  GeneralCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.07.23.
//

import UIKit

class GeneralCell: UITableViewCell {
    static let identifier = "GeneralCell"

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
}
