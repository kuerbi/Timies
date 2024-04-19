//
//  BuyPremiumCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.04.24.
//

import UIKit

class BuyPremiumCell: UITableViewCell {
    static let height: CGFloat = 180
    
    var didTouchPremiumButton: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        contentView.layer.cornerRadius = K.cornerRadius
        backgroundColor = .clear
    }
    
    @IBAction func buyPremiumTouchUpInside(_ sender: Any) {
        didTouchPremiumButton?()
    }
}
