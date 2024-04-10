//
//  TimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit

final class TimerView: UIView {
    private let lineWidth = 5.0
    private let titleLabel = UILabel()
    
    var duration: Int = 0 {
        didSet {
            setNeedsDisplay()
        }
    }
    
    var timeLeft: Int = 0 {
        didSet {
            setNeedsDisplay()
            titleLabel.text = Utils.secondsToClockFormat(timeLeft)
        }
    }
        
    var color: UIColor? = K.Colors.myWhite {
        didSet {
            titleLabel.textColor = color
        }
    }
    
    // Farbe des Kreises
    var circleColor: UIColor = K.Colors.myBlack {
        didSet {
            setNeedsDisplay()
        }
    }
    
    // Farbe des Stroke
    var strokeColor: UIColor = K.Colors.tintColor! {
        didSet {
            setNeedsDisplay()
        }
    }

    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupLabel()
     }
     
     required init?(coder: NSCoder) {
         super.init(coder: coder)
         setupLabel()
     }
    
    private func setupLabel() {
        titleLabel.text = ""
        titleLabel.textAlignment = .center
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 42, weight: .regular)
        
        addSubview(titleLabel)

        // Set up Auto Layout constraints to center the label
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        
        // Mittelpunkt des Kreises
        let center = CGPoint(x: bounds.width / 2, y: bounds.height / 2)
        let radius = min(bounds.width, bounds.height) / 2 - lineWidth / 2 // Radius des Kreises

        // Der gesamte Kreis zeichnen
        let fullCirclePath = UIBezierPath(arcCenter: center,
                                          radius: radius,
                                          startAngle: -CGFloat.pi / 2,
                                          endAngle: 2 * CGFloat.pi - CGFloat.pi / 2,
                                          clockwise: true)
        circleColor.setStroke()
        fullCirclePath.lineWidth = lineWidth // Breite der Kreislinie
        fullCirclePath.stroke()

        // Calculate percentage
        let percentage = -CGFloat(timeLeft) / CGFloat(duration)
        
        let endAngle = -CGFloat.pi / 2 + 2 * CGFloat.pi * percentage

        // Der Kreis zeichnen
        let percentagePath = UIBezierPath(arcCenter: center,
                                          radius: radius,
                                          startAngle: -CGFloat.pi / 2,
                                          endAngle: endAngle,
                                          clockwise: true)
        
        strokeColor.setStroke() // Farbe der Prozentlinie
        
        percentagePath.lineWidth = lineWidth // Breite der Prozentlinie
        percentagePath.lineCapStyle = .round
        percentagePath.stroke()
    }

}
