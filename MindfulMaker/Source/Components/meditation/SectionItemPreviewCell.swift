//
//  SectionItemPreviewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class SectionItemPreviewCell: UITableViewCell {
    static let identifier = "SectionItemPreviewCell"
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
    private var cornerRadius = 16.0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        layer.masksToBounds = false
        backgroundColor = .white
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        
    }
        
    func applyDesignForFirstCell(cellBounds: CGRect) {
        let maskPath = UIBezierPath(roundedRect: cellBounds, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath

        layer.mask = maskLayer
    }
    
    // TODO: Fix me
    func applyDesignForLastCell(cellBounds: CGRect) {
        let bounds = CGRect(x: cellBounds.origin.x, y: cellBounds.origin.y, width: cellBounds.size.width, height: cellBounds.height + 3)
        
        let maskPath = UIBezierPath(roundedRect: bounds, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))

        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath

        layer.masksToBounds = false
        layer.mask = maskLayer

        let shadowLayer = CAShapeLayer()
        shadowLayer.applyDefaultShadow()
        shadowLayer.shadowPath = maskPath.cgPath
    
        layer.insertSublayer(shadowLayer, at: 0)
    }
    
    func cleanDesign() {
        layer.shadowOpacity = 0.0
        layer.cornerRadius = 0.0
        layer.mask = nil
    }
}
