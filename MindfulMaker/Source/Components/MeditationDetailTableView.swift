//
//  MeditationDetailTableView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 25.06.23.
//

import UIKit

class MeditationDetailTableView: UITableView {
    override init(frame: CGRect, style: UITableView.Style) {
        super.init(frame: .zero, style: .grouped)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
