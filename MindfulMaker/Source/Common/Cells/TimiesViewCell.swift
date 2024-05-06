//
//  TimiesViewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.05.24.
//

import UIKit

class TimiesViewCell: UITableViewCell {
    override var frame: CGRect {
        get {
            return super.frame
        }
        set (newFrame) {
            var frame = newFrame
            frame.origin.y += 6
            frame.size.height -= 2 * 6
            super.frame = frame
        }
    }
}
