//
//  SectionItemPreviewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

final class SectionItemPreviewCell: UITableViewCell {
    static let identifier = "SectionItemPreviewCell"

    static let controlClassName = "UITableViewCellReorderControl"

    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    
    private let cornerRadius = 16.0
    
    var isLastCell: Bool = false
    
    var defaultTextColor: UIColor?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        layer.masksToBounds = false
        backgroundColor = .white
        
        defaultTextColor = titleLabel.textColor
    }
    
    override func setEditing(_ editing: Bool, animated: Bool) {
        super.setEditing(editing, animated: animated)
        
        if editing {
            titleLabel.textColor = UIColor.tintColor
            valueLabel.textColor = UIColor.tintColor
        } else {
            titleLabel.textColor = defaultTextColor
            valueLabel.textColor = defaultTextColor
        }
        
        if isLastCell {
            // applyDesignForLastCell(cellBounds: bounds)
        }
        
      //  if isEditing { setReorderImageColor(.tintColor) }
    }
    
    // For making the sort icon blue
//    func setReorderImageColor(_ color: UIColor) {
//        for view in subviews where view.classForCoder.description() == Self.controlClassName {
//            if let imageView = view.subviews
//                .first(where: { $0.isKind(of: UIImageView.self) }) as? UIImageView {
//                imageView.image = imageView.image?.withTintColor(color)
//            }
//        }
//    }
//        
//    func applyDesignForFirstCell(cellBounds: CGRect) {
//        let maskPath = UIBezierPath(roundedRect: cellBounds, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
//
//        let maskLayer = CAShapeLayer()
//        maskLayer.path = maskPath.cgPath
//
//        layer.mask = maskLayer
//    }
//
//    func applyDesignForLastCell(cellBounds: CGRect) {
//        let maskPath = UIBezierPath(roundedRect: cellBounds, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: cornerRadius, height: cornerRadius))
//
//        let maskLayer = CAShapeLayer()
//        maskLayer.path = maskPath.cgPath
//
//        layer.mask = maskLayer
//    }
    
    func cleanDesign() {
        layer.shadowOpacity = 0.0
        layer.cornerRadius = 0.0
        layer.mask = nil
    }
}
