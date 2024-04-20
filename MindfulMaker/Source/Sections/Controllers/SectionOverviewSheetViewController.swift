//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionOverviewSheetViewController: UIViewController {
    static let cellHeight = 52.0
    
    @IBOutlet weak var tableView: UITableView!
    
    var sectionService: SectionService!
    var inputSection: MeditationSection?
    var sectionPosition: Int
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    lazy var models: [LinkCellModel] = {
        let models: [LinkCellModel] = [
            LinkCellModel(title: "Starte Timer", handler: handleTimerTapped),
            LinkCellModel(title: "Play Sound", handler: handleSoundTapped),
            LinkCellModel(title: "Play Music", handler: handleMusicTapped)
        ]
        
        return models
    }()
    
    init(inputSection: MeditationSection?, sectionPosition: Int, completion: ((_ section: MeditationSection?) -> Void)?) {
        self.completion = completion
        self.inputSection = inputSection
        self.sectionPosition = sectionPosition

        super.init(nibName: nil, bundle: nil)
        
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

        if inputSection == nil {
            title = "section_new_title".localized()
        } else {
            title = String(format: "section_update_title".localized(), sectionPosition + 1)
        }
        
        setupTableView()
                
        switch inputSection?.type {
            case .timer:
                handleTimerTapped()
            default:
                break
        }
    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func handleTimerTapped() {                
        let timerSheetVC = SectionTimerSheetViewController()
        timerSheetVC.section = inputSection
        timerSheetVC.completion = completion
        
        navigationController?.pushViewController(timerSheetVC, animated: false)
    }
    
    private func handleSoundTapped() {
        let soundSheetVC = SectionSoundSheetViewController()
        soundSheetVC.section = inputSection
        soundSheetVC.completion = completion
        
        navigationController?.pushViewController(soundSheetVC, animated: false)
    }
    
    private func handleMusicTapped() {
        print("Music Tapped")

    }
}

//MARK: - TableViewDelegate
extension SectionOverviewSheetViewController:  UITableViewDelegate {
    
}

//MARK: - TableViewDataSource
extension SectionOverviewSheetViewController:  UITableViewDataSource {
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

