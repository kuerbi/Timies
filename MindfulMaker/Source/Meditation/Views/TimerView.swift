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
    private let pauseIcon = UIImageView()
    
    var duration: Int? = 0 {
        didSet {
            setNeedsDisplay()
        }
    }
    
    var timeLeft: Int? = 0 {
        didSet {
            setNeedsDisplay()
            if let timeLeft = timeLeft {
                titleLabel.text = Utils.secondsToClockFormat(timeLeft)
            }
        }
    }
        
    var color: UIColor? = K.Colors.myWhite {
        didSet {
            titleLabel.textColor = color
            pauseIcon.tintColor = color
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
    
    var isPaused: Bool = false {
        didSet {
            pauseIcon.image = isPaused ? UIImage(systemName: "play.fill") : UIImage(systemName: "pause.fill")
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
     }
     
     required init?(coder: NSCoder) {
         super.init(coder: coder)
         setupViews()
     }
    
    private func setupViews() {
        titleLabel.text = ""
        titleLabel.textAlignment = .center
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 42, weight: .regular)
        
        addSubview(titleLabel)
        
        pauseIcon.image = UIImage(systemName: "pause.fill")
        pauseIcon.translatesAutoresizingMaskIntoConstraints = false
        pauseIcon.isHidden = true
        
        // Set up Auto Layout constraints to center the label and icon
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
        addSubview(pauseIcon)
        
        NSLayoutConstraint.activate([
            pauseIcon.centerXAnchor.constraint(equalTo: centerXAnchor),
            pauseIcon.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            pauseIcon.widthAnchor.constraint(equalToConstant: 24.0),
            pauseIcon.heightAnchor.constraint(equalToConstant: 24.0),
        ])
    }

    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        
        guard timeLeft == timeLeft else { return }
        guard duration == duration else { return }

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
       
    
        let percentage = -CGFloat(timeLeft!) / CGFloat(duration!)
      
        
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
