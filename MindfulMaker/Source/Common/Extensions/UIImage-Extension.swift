//
//  UIImage-Extension.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 14.04.24.
//

import UIKit

extension UIImage {
    // Function to convert emoji to UIImage with centered alignment
    static func emojiToImage(emoji: String, size: CGSize) -> UIImage? {
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { (context) in
            UIColor.clear.set()
            let font = UIFont.systemFont(ofSize: size.height)
            let style = NSMutableParagraphStyle()
            style.alignment = .center
            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
                .paragraphStyle: style
            ]
            let attributedString = NSAttributedString(string: emoji, attributes: attributes)
            let textSize = attributedString.size()
            let textRect = CGRect(x: (size.width - textSize.width) / 2,
                                  y: (size.height - textSize.height) / 2,
                                  width: textSize.width,
                                  height: textSize.height)
            attributedString.draw(in: textRect)
        }
        return image
    }

}
