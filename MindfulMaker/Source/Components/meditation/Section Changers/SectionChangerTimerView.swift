//
//  SectionChangerTimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import UIKit

class SectionChangerTimerView: SectionChangerView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = UIColor.yellow
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
