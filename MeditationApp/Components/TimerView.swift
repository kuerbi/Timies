//
//  TimerView.swift
//  MeditationApp
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit

class TimerView: UIView {
    private let lineWidth = 3.0
    private let progressLayer = CAShapeLayer()
    private let progressBgLayer = CAShapeLayer()
    private let label = UILabel()
    
    var timeValue: Int = 0 {
        didSet {
            label.text = Utils.secondsToClockFormat(timeValue)
        }
    }
    
    var progress: CGFloat = 1.0 {
        didSet {
            animateProgress()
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
    
    func setProgress(_ progress: CGFloat, animated: Bool = false) {
        print("setProgress: \(progress)")
        self.progress = progress

        if animated {
            animateProgress()
        } else {
            progressLayer.strokeEnd = progress
        }
    }
    
    func resetProgress() {
        print(#function)
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        progressLayer.strokeEnd = 1.0
        CATransaction.commit()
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
        progressBgLayer.strokeColor = UIColor(named: "MyBlue2")?.cgColor
        progressBgLayer.fillColor = UIColor.clear.cgColor
        progressBgLayer.lineWidth = lineWidth
        progressBgLayer.lineCap = .round
        progressBgLayer.strokeEnd = 1.0
        
        layer.addSublayer(progressBgLayer)
        
        progressLayer.path = circularPath.cgPath
        progressLayer.strokeColor = UIColor.white.cgColor
        progressLayer.fillColor = UIColor.clear.cgColor
        progressLayer.lineWidth = lineWidth
        progressLayer.lineCap = .round
        progressLayer.strokeEnd = progress

        layer.addSublayer(progressLayer)
    }
    
    func pauseAnimation() {
        print(#function)
        progressLayer.removeAllAnimations()
    }
    
    func doAnimationProgress(duration: CGFloat) {
        let animation = CABasicAnimation(keyPath: "strokeEnd")

        animation.fromValue = progressLayer.strokeEnd
        animation.toValue = 0.0
        animation.duration = duration
        animation.fillMode = .forwards

        progressLayer.add(animation, forKey: "progressAnimation")
    }
    
    private func animateProgress() {
        let animation = CABasicAnimation(keyPath: "strokeEnd")

        animation.fromValue = progressLayer.strokeEnd
        animation.toValue = progress
        animation.duration = 60
        animation.fillMode = .forwards
        animation.isRemovedOnCompletion = false

        progressLayer.add(animation, forKey: "progressAnimation")

//        CATransaction.begin()
//        CATransaction.setDisableActions(true)
//        progressLayer.strokeEnd = progress
//        CATransaction.commit()
    }
}
