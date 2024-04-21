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
    private let titleLabel = UILabel()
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
        
    var color: UIColor? = K.Colors.timeViewColor {
        didSet {
            titleLabel.textColor = color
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
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let circleCenter = circleCenter else { return }
        guard let circleRadius = circleRadius else { return }
        
        super.touchesBegan(touches, with: event)
        print("WO BIST DU?")
        
//        // Toggle TimerType
//        if timerType == .total {
//            seconds = meditationService.totalTimeLeft
//        } else {
//            seconds = meditationService.currentTimeLeft
//        }
        
        guard let touch = touches.first else { return }
        let touchPoint = touch.location(in: self)
        
        // Berechne die Entfernung vom oberen Mittelpunkt des Kreises zum Berührungspunkt auf der Kreisumrandung
        let distance = distanceFromCenterToEdge(center: circleCenter, radius: circleRadius, point: touchPoint)
        
        print("Entfernung vom oberen Mittelpunkt zum Berührungspunkt auf der Kreisumrandung: \(distance)")
    }
    
    // Funktion zur Berechnung der Entfernung vom Mittelpunkt des Kreises zum Punkt auf der Umrandung
     func distanceFromCenterToEdge(center: CGPoint, radius: CGFloat, point: CGPoint) -> CGFloat {
         let dx = point.x - center.x
         let dy = point.y - center.y
         let angle = atan2(dy, dx)
         let distance = radius - sqrt(dx * dx + dy * dy)
         return abs(distance)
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
        circleRadius = min(bounds.width, bounds.height) / 2 - lineWidth / 2
        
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
