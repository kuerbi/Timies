//
//  HistoryCell.swift
//  MeditationApp
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit

class HistoryCell: UITableViewCell {

    override func awakeFromNib() {
        super.awakeFromNib()
        
        backgroundColor = UIColor(named: "MyWhite")
        
        layer.cornerRadius = 16.0
        layer.borderWidth = 0.0
        layer.borderColor = UIColor(named: "MyBlack")?.cgColor
        layer.masksToBounds = true
        
       
    }
}
