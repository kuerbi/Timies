//
//  StatsItemCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.04.24.
//

import UIKit

struct StatsItemModel {
    let title: String?
    let value: String?
}

class StatsItemCell: TimiesViewCell {
    static let height: CGFloat = 91
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        layer.cornerRadius = K.cornerRadius
        contentView.layer.cornerRadius = K.cornerRadius
    }

    func configure(title: String?, value: String?) {
        titleLabel.text = title
        valueLabel.text = value
    }
}
