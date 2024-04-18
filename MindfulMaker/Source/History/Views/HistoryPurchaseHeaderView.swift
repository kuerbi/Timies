//
//  HistoryPurchaseHeaderView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 17.04.24.
//

import UIKit

class HistoryPurchaseHeaderView: UIView {
    static let height: CGFloat = 300

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bodyLabel: UILabel!
    
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var buyPremiumButton: UIButton!
    
    private var numSessions: Int = 0
    private var numMaxSessions: Int = 0
    
    var closeView: (() -> Void)?

    func configure(numSessions: Int, numMaxSessions: Int) {
        self.numSessions = numSessions
        self.numMaxSessions = numMaxSessions
        
        titleLabel.text = "history_premium_title".localized()
        buyPremiumButton.setTitle("Buy Premium".localized(), for: .normal)
        
        bodyLabel.text = String(format: "history_premium_body".localized(), K.appName, numSessions, numMaxSessions)
        bodyView.layer.cornerRadius = K.cornerRadius
    }
    
    // MARK: - Intrinsic Content Size
    override var intrinsicContentSize: CGSize {
        return CGSize(width: UIView.noIntrinsicMetric, height: Self.height)
    }
    
    @IBAction func buyPremiumButtonTouchUpInside(_ sender: UIButton) {
        InAppPurchaseManager.shared.purchase(product: .premium)
    }
    
    @IBAction func closeButtonTouchUpInside(_ sender: UIButton) {
        closeView?()
    }
}
