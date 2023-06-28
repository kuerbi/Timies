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
        
    func applyDesignForFirstCell(cellSize: CGSize) {
        let frame = CGRect(x: 0, y: 0, width: cellSize.width, height: cellSize.height)

        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath

        layer.mask = maskLayer
    }
    
    // TODO: Fix me
    func applyDesignForLastCell(cellSize: CGSize) {
        let frame = CGRect(x: 0, y: 0, width: cellSize.width, height: cellSize.height)
                
        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath
                
        layer.applyDefaultShadow()
        layer.masksToBounds = true
        
        let sublayer = CALayer()
        sublayer.mask = maskLayer
        
        layer.addSublayer(sublayer)
    }
    
    func cleanDesign() {
        layer.shadowOpacity = 0.0
        layer.cornerRadius = 0.0
        layer.mask = nil
    }
}
