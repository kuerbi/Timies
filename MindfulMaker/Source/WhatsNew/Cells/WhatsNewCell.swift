//
//  WhatsNewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import UIKit

class WhatsNewCell: UITableViewCell {
    static let height: CGFloat = 120
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        

    }
    
    func configure(with model: WhatsNewModel) {
        titleLabel.text = model.title.localizedFeature()
        bodyLabel.text = model.body.localizedFeature()
    }
}
