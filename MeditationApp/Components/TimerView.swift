//
//  TimerView.swift
//  MeditationApp
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit

class TimerView: UIView {
    private let progressLayer = CAShapeLayer()
    private let progressBgLayer = CAShapeLayer()
    private let label = UILabel()
    private var hasInitialized = false
    
    var timeValue: Int = 0 {
        didSet {
            print("Set tTime Value")
            label.text = Utils.secondsToClockFormat(timeValue)
        }
    }
    
    var progress: CGFloat = 1.0 {
        didSet {
            if !hasInitialized {
                progressLayer.strokeEnd = 1.0
                hasInitialized = true
            } else {
                animateProgress()
            }
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLabel()
        setupProgressLayer()
     }
     
     required init?(coder: NSCoder) {
         super.init(coder: coder)
         setupLabel()
         setupProgressLayer()
     }
    
    private func setupLabel() {
        label.text = "00:00"
        label.textAlignment = .center
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.monospacedDigitSystemFont(ofSize: 70, weight: .thin)
        
        addSubview(label)

        // Set up Auto Layout constraints to center the label
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    private func setupProgressLayer() {
        let center = CGPoint(x: bounds.midX, y: bounds.midY)
        let radius = min(bounds.width, bounds.height) / 2
        let startAngle = -CGFloat.pi / 2
        let endAngle = startAngle + (2 * CGFloat.pi)
        
        let circularPath = UIBezierPath(arcCenter: center, radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: true)
        
        progressBgLayer.path = circularPath.cgPath
        progressBgLayer.strokeColor = UIColor.gray.cgColor
        progressBgLayer.fillColor = UIColor.clear.cgColor
        progressBgLayer.lineWidth = 8
        progressBgLayer.lineCap = .round
        progressBgLayer.strokeEnd = 0.0
        
        layer.addSublayer(progressBgLayer)
        
        progressLayer.path = circularPath.cgPath
        progressLayer.strokeColor = UIColor.white.cgColor
        progressLayer.fillColor = UIColor.clear.cgColor
        progressLayer.lineWidth = 8
        progressLayer.lineCap = .round
        progressLayer.strokeEnd = 0.0
        
        layer.addSublayer(progressLayer)
    }
    
    func stopAnimation() {
        progressLayer.removeAllAnimations()
    }
    
    private func animateProgress() {
//        let animation = CABasicAnimation(keyPath: "strokeEnd")
//
//        animation.fromValue = progressLayer.strokeEnd
//        animation.toValue = progress
//        animation.duration = 1
//        animation.fillMode = .forwards
//        animation.isRemovedOnCompletion = false
//
//        progressLayer.add(animation, forKey: "progressAnimation")
//
//        CATransaction.begin()
//        CATransaction.setDisableActions(true)
        progressLayer.strokeEnd = progress
//        CATransaction.commit()
//
//        if progress <= 0 {
//            print("PB END")
//            progressLayer.strokeEnd = 1.0
//            hasInitialized = false
//        }
    }
}
