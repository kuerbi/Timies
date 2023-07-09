//
//  MeditationDetailViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import SwinjectStoryboard

final class MeditationDetailViewController: UIViewController {
    static let storyboardID = "MeditationDetail"

    enum TableViewSections: Int {
        case general
        case reminder
        case sections
    }
    
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var previewPauseButton: UIButton!
        
    weak var generalCell: GeneralCell?
    weak var reminderCell: ReminderCell?
    
    var reminderHeader: UIView!
    var sectionsHeader: UIView!
    var generalHeader: UIView!
    
    var meditationService: MeditationService!
    
    var selectedSection: MeditationSection?
    
    var sectionItemAdd: SectionItemAdd!
    
    var isCreatingNew: Bool = false
    var isPreviewMusicPaused: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        startMeditationButton.isEnabled = meditationService.meditation.sections.count != 0
        
        addEditButton()
        
        generalHeader = Helpers.sectionHeader("General".localized(), view: view)
        reminderHeader = Helpers.sectionHeader("Reminder".localized(), view: view)
        sectionsHeader = Helpers.sectionHeader("Sections".localized(), view: view)
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        updateInfoBox()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
                
        isPreviewMusicPaused = UserDefaults.standard.bool(forKey: K.UserDefaults.previewMusicPaused)
        
        if !isPreviewMusicPaused {
            meditationService.playPreviewMusic()
        }
        
        if isCreatingNew {
            setEditing(true)
            meditationService.meditation = Meditation.empty()
        }
        
        previewPauseButton.setImage(UIImage(systemName: isPreviewMusicPaused ? "play.circle": "pause.circle"), for: .normal)
    }
    
    override func setEditing(_ editing: Bool, animated: Bool = true) {
        super.setEditing(editing, animated: animated)
        
        tableView.setEditing(editing, animated: true)
        
        if editing {
            meditationService.makeCopyOfMeditation()
            meditationService.stopPreviewMusic()
            
            addCancelButton()
            addDoneButton()
            
            sectionItemAdd.showWithAnimation()
            startMeditationButton.hideWithAnimation()
            previewPauseButton.hideWithAnimation()
            reminderCell?.editButton.showWithAnimation()
            
            SectionItemPreviewCell.lastCell?.stopPreview()
        } else {
            navigationItem.leftBarButtonItems = nil
            addEditButton()
            sectionItemAdd.hideWithAnimation()
            startMeditationButton.showWithAnimation()
            previewPauseButton.showWithAnimation()
            reminderCell?.editButton.hideWithAnimation()

            
            playOrPausePreviewMusic()
            
            // When we finished a new editing the meditation is not new anymore
            isCreatingNew = false
        }
        
        startMeditationButton.isEnabled = meditationService.meditation.sections.count > 0
    }
    
    private func updateInfoBox() {
//        titleLabel.text = meditationService.meditation.title
//        subtitleLabel.text = meditationService.meditation.subtitle
    }
    
    private func reloadData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            self.tableView.reloadData()
        }
    }
    
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        // TODO: Show callback should return a MeditationReason Domain Object with infos about the reason
        reasonsBoxViewController.show(animated: false) { reason in
            self.updateInfoBox()
        }
    }
    
    func setupTableView() {
        tableView.register(UINib(nibName: SectionItemPreviewCell.identifier, bundle: nil), forCellReuseIdentifier: SectionItemPreviewCell.identifier)
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.register(UINib(nibName: ReminderCell.identifier, bundle: nil), forCellReuseIdentifier: ReminderCell.identifier)
        tableView.register(UINib(nibName: SectionItemAdd.identifier, bundle: nil), forCellReuseIdentifier: SectionItemAdd.identifier)
        tableView.register(UINib(nibName: GeneralCell.identifier, bundle: nil), forCellReuseIdentifier: GeneralCell.identifier)
        
        tableView.backgroundColor = .clear
        tableView.allowsSelectionDuringEditing = true
        tableView.delegate = self
        tableView.dataSource = self
        
        sectionItemAdd = tableView.dequeueReusableCell(withIdentifier: SectionItemAdd.identifier) as? SectionItemAdd
        sectionItemAdd.isHidden = true
        sectionItemAdd.pressedActionButton = {
            let sectionNumber = self.meditationService.meditation.sections.count
            
            // Create a new Section
            self.showSectionChangerWith(section: MeditationSection.empty(), sectionNumber: sectionNumber, action: .new) { section  in
                if let section = section {
                    self.meditationService.insertSectionAt(section, at: sectionNumber)
                }
                
                self.reloadData()
            }
        }
    }

    @IBAction func previewPauseButtonPressed(_ sender: UIButton) {
        let userDefaults = UserDefaults.standard
        
        userDefaults.setValue(!isPreviewMusicPaused, forKey: K.UserDefaults.previewMusicPaused)
        
        isPreviewMusicPaused = !isPreviewMusicPaused
        
        sender.setImage(UIImage(systemName: isPreviewMusicPaused ? "play.circle": "pause.circle"), for: .normal)
        
        playOrPausePreviewMusic()
    }
    
    private func playOrPausePreviewMusic() {
        if isPreviewMusicPaused {
            meditationService.stopPreviewMusic()
        } else {
            meditationService.playPreviewMusic()
        }
    }
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {
        meditationService.meditation = meditationService.meditation
        
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    
    @objc func editButtonPressed(_ sender: UIBarButtonItem) {
        setEditing(true)
    }
    
    private func addCancelButton() {
        let cancelButton = UIBarButtonItem(title: "Cancel".localized(), style: .plain, target: self, action: #selector(cancelButtonPressed))
        
        navigationItem.leftBarButtonItem = cancelButton
    }
    
    private func addDoneButton() {
        let doneButton = UIBarButtonItem(title: "Done".localized(), style: .plain, target: self, action: #selector(doneButtonPressed))
        
        navigationItem.rightBarButtonItems = nil
        navigationItem.rightBarButtonItem = doneButton
    }
    
    private func addEditButton() {
        let editButton = UIBarButtonItem(image: UIImage(systemName: "pencil"), style: .plain, target: self, action: #selector(editButtonPressed))

        let archiveButton =  UIBarButtonItem(image: UIImage(systemName: "archivebox"), style: .plain, target: self, action: #selector(archiveButtonPressed))
        
        navigationItem.rightBarButtonItems = [ editButton, archiveButton ]
    }
    
    private func cancelChanges() {
        self.meditationService.resetMeditation()
        self.setEditing(false)
        self.reloadData()

        if self.isCreatingNew {
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    @objc func cancelButtonPressed() {
        if meditationService.meditationHasChanges {
            let alertView = SeshAlertViewController()
            
            alertView.yesPressed = cancelChanges
            alertView.show()
        } else {
            cancelChanges()
        }

    }
    
    @objc func archiveButtonPressed() {
        let seshAlert = SeshAlertViewController()
        seshAlert.show()
                
        seshAlert.titleText = "archive_meditation_title".localized()
        seshAlert.bodyText =  "archive_meditation_body".localized()
        
        seshAlert.yesPressed = {
            self.meditationService.archiveMeditation()
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    @objc func doneButtonPressed() {
        if isCreatingNew {
            meditationService.createMeditation()
        } else {
            meditationService.updateMeditation()
        }
        
        setEditing(false)
    }

    private func showSectionChangerWith(section: MeditationSection, sectionNumber: Int, action: MeditationAction, completion: @escaping (_ section: MeditationSection?)->Void) {
        let sheetController = SectionChangerSheetViewController(
            section: section,
            meditationService: meditationService,
            action: action,
            sectionNumber: sectionNumber,
            numSections: meditationService.meditation.sections.count
        )
        
        sheetController.showSheet(animated: true, completion: completion)
    }
}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource  {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == TableViewSections.general.rawValue {
            return generalHeader
        } else if section == TableViewSections.reminder.rawValue {
            return reminderHeader
        } else {
            return sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == TableViewSections.sections.rawValue {
            return sectionsHeader?.frame.height ?? 0
        } else if section == TableViewSections.general.rawValue {
            return generalHeader?.frame.height ?? 0
        } else {
            return reminderHeader?.frame.height ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let sections = meditationService.meditation.sections
                
        if indexPath.section == TableViewSections.general.rawValue {
            return 128
        } else if indexPath.section == TableViewSections.reminder.rawValue {
            return 111
        } else {
            // TODO: Maybe should fix hardcoded values
            return indexPath.row == sections.count ? 88 : 53
        }
    }
    
    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        let sections = meditationService.meditation.sections
        
        return indexPath.row < sections.count ? .delete : .none
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let section = meditationService.meditation.sections[indexPath.row]
            meditationService.delete(section: section)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    func tableView(_ tableView: UITableView, shouldIndentWhileEditingRowAt indexPath: IndexPath) -> Bool {
        return false
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        guard destinationIndexPath.section == 2 else {  return  }
        
        let sections = meditationService.meditation.sections
        
        // TODO: Change design if the sourceIndexPath was the last row
                    
        if sourceIndexPath.row == sections.count {
            if sourceIndexPath.row != destinationIndexPath.row {
                // Insert new Section between elements
                showSectionChangerWith(section: MeditationSection.empty(), sectionNumber: destinationIndexPath.row, action: .new) { section in
                    if let section = section {
                        self.meditationService.insertSectionAt(section, at: destinationIndexPath.row)
                    }
                    self.reloadData()
                }
            }
        } else {
            if sourceIndexPath.section == TableViewSections.sections.rawValue && destinationIndexPath.section == TableViewSections.sections.rawValue {
                let sourceSection = meditationService.meditation.sections[sourceIndexPath.row]
                
                meditationService.meditation.sections.remove(at: sourceIndexPath.row)
                meditationService.meditation.sections.insert(sourceSection, at: destinationIndexPath.row)
               
                // ugly solution. but it works. it fix a design issues, means. when we don't reload the table and we
                // swaped the last cell (which has a shadow) with another cell the shadow is not more on the last cell
                if !tableView.hasUncommittedUpdates {
                    tableView.reloadData()
                }
            }
        }
        
    
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        let sections = meditationService.meditation.sections
        
        if proposedDestinationIndexPath.row == sections.count || proposedDestinationIndexPath.section != TableViewSections.sections.rawValue {
            return sourceIndexPath
        }
        
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == TableViewSections.sections.rawValue
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            let meditation = meditationService.meditation
            
            if indexPath.section == TableViewSections.sections.rawValue {
                if indexPath.row < meditation.sections.count {
                    selectedSection = meditation.sections[indexPath.row]
                    
                    // Edit a Section
                    showSectionChangerWith(section: selectedSection!, sectionNumber: indexPath.row, action: .edit) { section in
                        if let section = section {
                            self.meditationService.updateSectionAt(section, at: indexPath.row)
                        }
                    
                        self.reloadData()
                    }
                } else {
                    selectedSection = nil
                }
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section <= 1 {
            return 1
        }
        
        if section == TableViewSections.sections.rawValue {
            return meditationService.meditation.sections.count + 1
        }
        
        return 1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == TableViewSections.general.rawValue {
            generalCell = tableView.dequeueReusableCell(withIdentifier: GeneralCell.identifier, for: indexPath) as? GeneralCell
            
            generalCell?.configure(with: meditationService.meditation)
            
            return generalCell!
        } else if indexPath.section == TableViewSections.reminder.rawValue {
            reminderCell = tableView.dequeueReusableCell(withIdentifier: ReminderCell.identifier, for: indexPath) as? ReminderCell
            
            // TODO: Fill with data
            
            return reminderCell!
        } else if indexPath.section == TableViewSections.sections.rawValue {
            let sections = meditationService.meditation.sections
            
            if indexPath.row < sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: SectionItemPreviewCell.identifier, for: indexPath) as! SectionItemPreviewCell
                
                if indexPath.row < sections.count {
                    let section = sections[indexPath.row]
                    
                    cell.configure(with: section)
                  }
                
                return cell
            } else {
                return sectionItemAdd
            }
        }
        
        return UITableViewCell(frame: CGRect.zero)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.section == TableViewSections.sections.rawValue {
            let cell = (cell as? SectionItemPreviewCell)
            let sections = meditationService.meditation.sections
            
            if sections.count > 1 {
                if indexPath.row == 0 {
                    cell?.applyDesignForFirstCell()
                } else if indexPath.row == sections.count - 1 {
                    cell?.applyDesignForLastCell()
                }
            } else {
                cell?.applyDesignForOnlyOneCell()
            }
            
         
        }
    }
}
