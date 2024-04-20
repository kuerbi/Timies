//
//  TimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit

enum TimerType: Int {
    case total = 0
    case section = 1
}

final class TimerView: UIView {
    var parent: MasterViewController?
    
    private let lineWidth = 5.0
    private let titleLabel = UILabel()
    private let timerTypeLabel = UILabel()
    
    public var isPaused = false
    
    var circleCenter: CGPoint?
    
    public private(set) var timerType: TimerType? {
        set {
            UserDefaults.standard.setValue(newValue?.rawValue, forKey: K.UserDefaults.timerType)
        }
        
        get {
            return TimerType(rawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.timerType))
        }
    }
    
    var value: CGFloat? {
        didSet {
            
            setNeedsDisplay()
        }
    }
    
    var sectionDuration: Int = 0 {
        didSet {
            setNeedsDisplay()
        }
    }
    
    var totalDuration: Int = 0 {
        didSet {
            setNeedsDisplay()
        }
    }
    
    var seconds: Int = 0 {
        didSet {
            setNeedsDisplay()
            titleLabel.text = Utils.secondsToClockFormat(seconds)
        }
    }
    
    var title: String? {
        set {
            titleLabel.text = newValue
        }
        
        get {
            return titleLabel.text
        }
    }
        
    var color: UIColor? = K.Colors.myBlack {
        didSet {
            titleLabel.textColor = color
            timerTypeLabel.textColor = color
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
        setupViews()
     }
     
     required init?(coder: NSCoder) {
         super.init(coder: coder)
         setupViews()
     }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        print("WO BIST DU?")
    }
    
    func toggleTimerType() {
        timerType = timerType == .section ? .total : .section
        
        updateTypeLabel()
        setNeedsDisplay()
    }
    
    func updateTypeLabel() {
        if timerType == .section {
            timerTypeLabel.text = "Section".localized()
        } else {
            timerTypeLabel.text = "Total".localized()
        }
    }
    
    private func setupViews() {
        backgroundColor = UIColor.clear
        color = UIColor(named: "MyBlack")!
        
        titleLabel.text = "Time?"
        titleLabel.textAlignment = .center
        titleLabel.textColor = color
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 42, weight: .regular)
        
        timerTypeLabel.textAlignment = .center
        timerTypeLabel.textColor = color
        timerTypeLabel.translatesAutoresizingMaskIntoConstraints = false
        updateTypeLabel()
        
        circleCenter = CGPoint(x: bounds.width / 2, y: bounds.height / 2)
        
        addSubview(timerTypeLabel)
        addSubview(titleLabel)
        
        // Set up Auto Layout constraints to center the label and icon
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
        addSubview(timerTypeLabel)
        
        NSLayoutConstraint.activate([
            timerTypeLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            timerTypeLabel.bottomAnchor.constraint(equalTo: titleLabel.topAnchor, constant: -12),
        ])
        
    }
    


  

    
    override func draw(_ rect: CGRect) {
        guard let circleCenter = circleCenter else { return }
        print("DRAW")
        
        super.draw(rect)
        
        // Mittelpunkt des Kreises
        let radius = min(bounds.width, bounds.height) / 2 - lineWidth / 2 // Radius des Kreises

        // Der gesamte Kreis zeichnen
        let fullCirclePath = UIBezierPath(arcCenter: circleCenter,
                                          radius: radius,
                                          startAngle: -CGFloat.pi / 2,
                                          endAngle: 2 * CGFloat.pi - CGFloat.pi / 2,
                                          clockwise: true)
        circleColor.setStroke()
        fullCirclePath.lineWidth = lineWidth // Breite der Kreislinie
        fullCirclePath.stroke()

        // Calculate percentage
                
        let percentage = CGFloat(seconds) / CGFloat(totalDuration)
        
        print("percentage: \(percentage)")
        print("seconds: \(seconds)")
        print("totalDuration: \(totalDuration)")

        let endAngle = -CGFloat.pi / 2 + 2 * CGFloat.pi * percentage

        // Der Kreis zeichnen
        let percentagePath = UIBezierPath(arcCenter: circleCenter,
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
