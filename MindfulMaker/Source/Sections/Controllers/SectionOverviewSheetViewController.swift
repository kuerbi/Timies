//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit
import BottomSheet
import SwinjectStoryboard

class SectionOverviewSheetViewController: SheetViewController {
    static let cellHeight = 52.0
    
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var tableView: UITableView!
    
    var sectionService: SectionService!
    
    var inputSection: MeditationSection?
    var sectionPosition: Int
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    lazy var models: [LinkCellModel] = {
        let models: [LinkCellModel] = [
            LinkCellModel(title: "Timer", handler: openTimerSheet),
            LinkCellModel(title: "Sound Bowl", handler: openSoundSheet),
            LinkCellModel(title: "Background Music", handler: openMusicSheet)
        ]
        
        return models
    }()
    
    init(inputSection: MeditationSection?, sectionPosition: Int, completion: ((_ section: MeditationSection?) -> Void)?) {
        self.completion = completion
        self.inputSection = inputSection
        self.sectionPosition = sectionPosition

        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 220
        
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
        completion?(nil)
    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    
    private func openTimerSheet() {
        let timerSheetVC = SectionTimerSheetViewController()
        timerSheetVC.section = inputSection
        timerSheetVC.completion = completion
        
        navigationController?.pushViewController(timerSheetVC, animated: false)
    }
    
    private func openSoundSheet() {
        let soundSheetVC = SectionSoundSheetViewController()
        soundSheetVC.section = inputSection
        soundSheetVC.completion = completion
        soundSheetVC.service = container.resolve(SoundBowlSoundService.self)
        
        navigationController?.pushViewController(soundSheetVC, animated: false)
    }
    
    private func openMusicSheet() {
        let soundSheetVC = SectionSoundSheetViewController()
        soundSheetVC.section = inputSection
        soundSheetVC.completion = completion
        soundSheetVC.service = container.resolve(MusicSoundService.self)
        
        navigationController?.pushViewController(soundSheetVC, animated: false)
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

