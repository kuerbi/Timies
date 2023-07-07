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
    
    // we store the last cell so that we know what was the last cell the user has pressed to show the preview
    static var lastCell: SectionItemPreviewCell?

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var valueLabel: UILabel!
    @IBOutlet weak var actionButton: UIButton!
    
    private let cornerRadius = 16.0
    
    var isLastCell: Bool = false
    
    var defaultTextColor: UIColor?
        
    var section: MeditationSection!
    
    var isExecuting: Bool = false
    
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
            titleLabel.textColor = K.Colors.editableColor
            valueLabel.textColor = K.Colors.editableColor
            actionButton.isHidden = true
        } else {
            titleLabel.textColor = defaultTextColor
            valueLabel.textColor = defaultTextColor
            actionButton.isHidden = false
        }
        
//        if isLastCell {
//            // applyDesignForLastCell(cellBounds: bounds)
//        }
        
      //  if isEditing { setReorderImageColor(.tintColor) }
    }
    
    func executePreview() {
        if section.command is MeditationSectionCommandAudio {
            actionButton.setBackgroundImage(UIImage(systemName: "stop.circle"), for: .normal)
        }
        
        section.command.executePreview()
    }
    
    func stopPreview() {
        if section.command is MeditationSectionCommandAudio {
            actionButton.setBackgroundImage(UIImage(systemName: "play.circle"), for: .normal)
        }
        
        section.command.stopPreview()
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        
        if isEditing { return }
        
        if let lastCell = SectionItemPreviewCell.lastCell, lastCell != self {
            lastCell.stopPreview()
        }
        
        isExecuting = !isExecuting
        isExecuting ? executePreview() : stopPreview()

        SectionItemPreviewCell.lastCell = self
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        isExecuting = false
    }
    
    func configure(with section: MeditationSection) {
        self.section = section
        
        titleLabel.text = section.title
        valueLabel.text = section.value
        
        switch section.type {
            case .timer:
                actionButton.setBackgroundImage(UIImage(systemName: "timer.circle"), for: .normal)
            case .pause:
                actionButton.setBackgroundImage(UIImage(systemName: "timer.circle"), for: .normal)
            case .sound:
                actionButton.setBackgroundImage(UIImage(systemName: "play.circle"), for: .normal)
            case .music:
                actionButton.setBackgroundImage(UIImage(systemName: "play.circle"), for: .normal)
            case .picture:
                actionButton.setBackgroundImage(UIImage(systemName: "photo.circle"), for: .normal)
            case .affirmation:
                actionButton.setBackgroundImage(UIImage(systemName: "book.circle"), for: .normal)
            case .guide:
                actionButton.setBackgroundImage(UIImage(systemName: "book.circle"), for: .normal)
        }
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
