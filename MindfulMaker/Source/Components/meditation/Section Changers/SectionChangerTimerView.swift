//
//  SectionChangerTimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 03.07.23.
//

import UIKit

class SectionChangerTimerView: SectionChangerView {
    override init(section: MeditationSection) {
        super.init(section: section)
        backgroundColor = UIColor.white
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
