//
//  TimerView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.06.23.
//

import UIKit
import SwinjectStoryboard

enum TimerType: Int {
    case total = 0
    case section = 1
}

final class TimerView: UIView {
    var meditationService: MeditationService!
    var parent: MasterViewController?
    
    private let lineWidth = 5.0
    private let timeLabel = UILabel()
    private let timerTypeLabel = UILabel()
    
    public var isPaused = false
    
    var circleCenter: CGPoint?
    var circleRadius: Double?
    
    public private(set) var timerType: TimerType? {
        set {
            UserDefaults.standard.setValue(newValue?.rawValue, forKey: K.UserDefaults.timerType)
            
            if timerType == .section {
                timerTypeLabel.text = "Section".localized()
            } else {
                timerTypeLabel.text = "Total".localized()
            }
            
            timerTypeLabel.text = "Section".localized()
        }
        
        get {
            return TimerType(rawValue: UserDefaults.standard.integer(forKey: K.UserDefaults.timerType))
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
            timeLabel.text = Utils.secondsToClockFormat(seconds)
        }
    }
            
    var color: UIColor? = K.Colors.timeViewColor {
        didSet {
            timeLabel.textColor = color
            timerTypeLabel.textColor = color
        }
    }
    
    // Farbe des Kreises
    var circleColor: UIColor = K.Colors.timeViewColor {
        didSet {
            setNeedsDisplay()
        }
    }
    
    // Farbe des Stroke
    var strokeColor: UIColor = K.Colors.timeViewTintColor {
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
        
        meditationService = SwinjectStoryboard.defaultContainer.resolve(MeditationService.self)!
        
        timeLabel.text = "Time?"
        timeLabel.textAlignment = .center
        timeLabel.textColor = color
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        timeLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 42, weight: .regular)
        
        timerTypeLabel.textAlignment = .center
        timerTypeLabel.textColor = color
        timerTypeLabel.translatesAutoresizingMaskIntoConstraints = false
        updateTypeLabel()
        
        circleCenter = CGPoint(x: bounds.width / 2, y: bounds.height / 2)
        circleRadius = min(bounds.width, bounds.height) / 2 - lineWidth / 2
        
        addSubview(timerTypeLabel)
        addSubview(timeLabel)
        
        // Set up Auto Layout constraints to center the label and icon
        NSLayoutConstraint.activate([
            timeLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            timeLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
        addSubview(timerTypeLabel)
        
        NSLayoutConstraint.activate([
            timerTypeLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            timerTypeLabel.bottomAnchor.constraint(equalTo: timeLabel.topAnchor, constant: -12),
        ])
        
    }
        
    override func draw(_ rect: CGRect) {
        guard let circleCenter = circleCenter else { return }
        guard let circleRadius = circleRadius else { return }

        print("DRAW")
        
        super.draw(rect)
        
        // TODO:
        // circleRadius =

        // Der gesamte Kreis zeichnen
        let fullCirclePath = UIBezierPath(arcCenter: circleCenter,
                                          radius: circleRadius,
                                          startAngle: -CGFloat.pi / 2,
                                          endAngle: 2 * CGFloat.pi - CGFloat.pi / 2,
                                          clockwise: true)
        circleColor.setStroke()
        fullCirclePath.lineWidth = lineWidth // Breite der Kreislinie
        fullCirclePath.stroke()

        // Calculate percentage
        let duration = timerType == .total ? totalDuration : sectionDuration
        let percentage = CGFloat(seconds) / CGFloat(duration)
        
        print("percentage: \(percentage)")
        print("seconds: \(seconds)")
        print("totalDuration: \(totalDuration)")

        let endAngle = -CGFloat.pi / 2 + 2 * CGFloat.pi * percentage

        // Der Kreis zeichnen
        let percentagePath = UIBezierPath(arcCenter: circleCenter,
                                          radius: circleRadius,
                                          startAngle: -CGFloat.pi / 2,
                                          endAngle: endAngle,
                                          clockwise: true)
        
        strokeColor.setStroke() // Farbe der Prozentlinie
        
        percentagePath.lineWidth = lineWidth // Breite der Prozentlinie
        percentagePath.lineCapStyle = .round
        percentagePath.stroke()
    }
}
