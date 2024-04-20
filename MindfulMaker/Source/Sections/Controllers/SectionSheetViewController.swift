//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSheetViewController: UIViewController {
    static let cellHeight = 52.0
    
    @IBOutlet weak var tableView: UITableView!
    
    var sectionService: SectionService!
    var inputSection: MeditationSection?
    
    lazy var models: [LinkCellModel] = {
        let models: [LinkCellModel] = [
            LinkCellModel(title: "Starte Timer", handler: handleTimerTapped),
            LinkCellModel(title: "Play Sound", handler: handleSoundTapped),
            LinkCellModel(title: "Play Music", handler: handleMusicTapped)
        ]
        
        return models
    }()
    
    init(inputSection: MeditationSection?) {
        super.init(nibName: nil, bundle: nil)
        
        self.inputSection = inputSection
//
//        self.inputSection = section
//        self.action = action
//        self.sectionNumber = sectionNumber
//        self.numSections = numSections
//        self.outputSection = self.inputSection
//        self.meditationService = meditationService
//        
        
//        possibleSections = [
//            MeditationSection.timer(duration: inputSection.duration),
//            MeditationSection.pause(duration: inputSection.duration),
//            MeditationSection.sound(ressource: inputSection.ressource, source: inputSection.source),
//            MeditationSection.music(ressource: inputSection.ressource, source: inputSection.source),
//        ]
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 52 * 3

        
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]

        title = "What should happen next?".localized()
        
        setupTableView()
        
        print("TYPE??? \(inputSection?.type.rawValue)")
        
        switch inputSection?.type {
            case .timer:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .pause:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .sound:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .music:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .picture:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .affirmation:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .guide:
                let timerSheetVC = SectionTimerSheetViewController()
                navigationController?.pushViewController(timerSheetVC, animated: false)
            case .none:
                break
        }
        

    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func handleTimerTapped() {
        print("Timer Tapped")
                
        let timerSheetVC = SectionTimerSheetViewController()
        navigationController?.pushViewController(timerSheetVC, animated: false)
    }
    
    private func handleSoundTapped() {
        print("Sound Tapped")

    }
    
    private func handleMusicTapped() {
        print("Music Tapped")

    }
}

//MARK: - TableViewDelegate
extension SectionSheetViewController:  UITableViewDelegate {
    
}

//MARK: - TableViewDataSource
extension SectionSheetViewController:  UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return Self.cellHeight
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: LinkViewCell.identifier, for: indexPath) as! LinkViewCell
        
        cell.configure(with: models[indexPath.row])
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        models[indexPath.row].handler()
    }
}

