//
//  MeditationTimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 01.07.23.
//

import UIKit

final class MeditationTimerView: UIView {
    let nibName = "MeditationTimerView"
    var contentView: UIView?
   
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

        guard let view = loadViewFromNib() else { return }
        view.frame = self.bounds
        self.addSubview(view)
        contentView = view
    }

    func loadViewFromNib() -> UIView? {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: nibName, bundle: bundle)
        return nib.instantiate(withOwner: self, options: nil).first as? UIView
    }
}
