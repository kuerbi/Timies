//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit
import BottomSheet
import SwinjectStoryboard

class SectionOverviewSheetViewController: SectionSheetViewController {
    static let cellHeight = 52.0
        
    @IBOutlet weak var tableView: UITableView!
    
    let container = SwinjectStoryboard.defaultContainer
    
    var sectionService: SectionService!
    
    lazy var models: [LinkCellModel] = {
        let models: [LinkCellModel] = [
            LinkCellModel(title: "Timer", handler: openTimerSheet),
            LinkCellModel(title: "Sound Bowl", handler: openSoundSheet),
            LinkCellModel(title: "Background Music", handler: openMusicSheet)
        ]
        
        return models
    }()
    
    init(inputSection: MeditationSection?, sectionPosition: Int, onDismiss: (() -> Void)?, completion: ((_ section: MeditationSection?, _ position: Int) -> Void)?) {
        super.init()
        
        self.onDismiss = onDismiss
        self.completion = completion
        self.inputSection = inputSection
        self.sectionPosition = sectionPosition
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 160
        
        if inputSection == nil {
            title = "section_new_title".localized()
        } else {
            title = String(format: "section_update_title".localized(), sectionPosition + 1)
        }
        
        setupTableView()
                
        switch inputSection?.type {
            case .timer:
                openTimerSheet()
            case .sound:
                openSoundSheet()
            case .music:
                openMusicSheet()
            default:
                break
        }
    }
    
    @IBAction func deleteSectionTapped(_ sender: UIButton) {
        dismiss(animated: true)
                
        // sectionService.delete(section: inputSection)
        
        completion?(nil, sectionPosition)
    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
    }
    
    private func openTimerSheet() {
        let timerSheetVC = SectionTimerSheetViewController()
        timerSheetVC.section = inputSection
        timerSheetVC.sectionPosition = sectionPosition
        timerSheetVC.completion = completion
        timerSheetVC.onDismiss = onDismiss

        navigationController?.pushViewController(timerSheetVC, animated: false)
    }
    
    private func openSoundSheet() {
        let soundSheetVC = SectionSoundSheetViewController()
        soundSheetVC.service = container.resolve(SoundBowlSoundService.self)
        soundSheetVC.section = inputSection
        soundSheetVC.sectionPosition = sectionPosition
        soundSheetVC.completion = completion
        soundSheetVC.onDismiss = onDismiss

        soundSheetVC.title = "Sound Bowl".localized()
        
        navigationController?.pushViewController(soundSheetVC, animated: false)
    }
    
    private func openMusicSheet() {
        let soundSheetVC = SectionSoundSheetViewController()
        soundSheetVC.service = container.resolve(MusicSoundService.self)
        soundSheetVC.section = inputSection
        soundSheetVC.sectionPosition = sectionPosition
        soundSheetVC.completion = completion
        soundSheetVC.onDismiss = onDismiss

        soundSheetVC.title = "Background Music".localized()

        navigationController?.pushViewController(soundSheetVC, animated: false)
    }
}

//MARK: - TableViewDelegate
extension SectionOverviewSheetViewController:  UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        models[indexPath.row].handler()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return Self.cellHeight
    }
}

//MARK: - TableViewDataSource
extension SectionOverviewSheetViewController:  UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: LinkViewCell.identifier, for: indexPath) as! LinkViewCell
        
        cell.configure(with: models[indexPath.row])
        
        return cell
    }
}

