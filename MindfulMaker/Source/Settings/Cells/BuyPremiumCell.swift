//
//  BuyPremiumCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.04.24.
//

import UIKit

class BuyPremiumCell: UITableViewCell {
    static let height: CGFloat = 275

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        contentView.layer.cornerRadius = K.cornerRadius
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    @IBAction func buyPremiumTouchUpInside(_ sender: Any) {
        InAppPurchaseManager.shared.purchase(product: .premium)
    }
    
}
