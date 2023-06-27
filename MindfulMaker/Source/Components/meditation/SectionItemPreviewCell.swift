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
    
    private var cornerRadius = 16.0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
    }
    
    func applyDesignForFirstCell(cellSize: CGSize) {
        let frame = CGRect(x: 0, y: 0, width: cellSize.width, height: cellSize.height)

        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath

        contentView.layer.mask = maskLayer
        layer.cornerRadius = cornerRadius
    }
    
    // TODO: Fix me
    func applyDesignForLastCell(cellSize: CGSize) {
        let frame = CGRect(x: 0, y: 0, width: cellSize.width, height: cellSize.height)
        
        print(cellSize)
        
        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let shadowMaskPath = UIBezierPath(roundedRect: frame.offsetBy(dx: 0, dy: 3), byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))

        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath
        
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 3)
        layer.shadowOpacity = 0.2
        layer.shadowRadius = 0
        layer.shadowPath = shadowMaskPath.cgPath
        
        contentView.layer.mask = maskLayer
        layer.mask = maskLayer
        layer.cornerRadius = cornerRadius

    }
}
