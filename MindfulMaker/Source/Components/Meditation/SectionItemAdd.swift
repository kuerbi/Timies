//
//  SectionItemAdd.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

final class SectionItemAdd: UITableViewCell {
    static let identifier = "SectionItemAdd"
    
    @IBOutlet weak var addSectionButton: UIButton!
    
    var pressedActionButton: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        backgroundColor = .clear
        
        addSectionButton.tintColor = UIColor(named: "MyGreen")
    }

    @IBAction func sectionButtonPressed(_ sender: UIButton) {
        if let pressedActionButton = pressedActionButton {
            pressedActionButton()
        }
    }
    
}
