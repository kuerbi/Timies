//
//  CustomButtonView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.04.24.
//

import Foundation
import UIKit

class ButtonCell: UITableViewCell {
    // MARK: - Touch Handling
    lazy var overview = {
        let view = UIView()
        
        view.frame = contentView.frame
        view.backgroundColor = K.Colors.myWhite
        view.alpha = 0.5
        view.layer.cornerRadius = K.cornerRadius

        return view
    }()
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)

        contentView.addSubview(overview)
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
                
        overview.removeFromSuperview()
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesCancelled(touches, with: event)
        
        overview.removeFromSuperview()
    }
}
