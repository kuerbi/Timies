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
    
    private let cornerRadius = 16.0
    
    var isLastCell: Bool = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        layer.masksToBounds = false
        backgroundColor = .white
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        
        if isLastCell {
            applyDesignForLastCell(cellBounds: bounds)
        }
    }
        
    func applyDesignForFirstCell(cellBounds: CGRect) {
        let maskPath = UIBezierPath(roundedRect: cellBounds, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath

        layer.mask = maskLayer
    }
    
    func applyDesignForLastCell(cellBounds: CGRect) {
        layer.applyDefaultShadow()
        layer.masksToBounds = false
        layer.cornerRadius = 16.0
        
        let maskPath = UIBezierPath(roundedRect: bounds, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
        
        let maskLayer = CAShapeLayer()
        maskLayer.path = maskPath.cgPath
        
        contentView.layer.mask = maskLayer
    }
    
    func cleanDesign() {
        layer.shadowOpacity = 0.0
        layer.cornerRadius = 0.0
        layer.mask = nil
    }
}
