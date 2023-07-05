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
    
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var previewPauseButton: UIButton!
    
    @IBOutlet var meditationHeader: UIStackView!
    
    let sectionMasterHeader = 0
    let sectionReminder = 1
    let sectionListSection = 2
    
    weak var reminderCell: ReminderCell?
    
    var reminderHeader: UIView!
    var sectionsHeader: UIView!
    var masterHeader: UIView!
    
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
        
        if isCreatingNew {
            isEditing = true
            meditationService.meditation = Meditation(title: "No Title", subtitle: "No Subtitle", sections: [])
        }
        
        reminderHeader = Helpers.sectionHeader("Reminder", view: view)
        sectionsHeader = Helpers.sectionHeader("Instructions", view: view)
        masterHeader = sectionHeaderMaster()
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        updateInfoBox()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if isCreatingNew {
            showReasonsBox()
        }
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
        titleLabel.text = meditationService.meditation.title
        subtitleLabel.text = meditationService.meditation.subtitle
    }
    
    private func reloadData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            self.tableView.reloadData()
        }
    }
    
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        // TODO: Show callback should return a MeditationReason Domain Object with infos about the reason
        reasonsBoxViewController.show(parentController: self, animated: false) {
            self.updateInfoBox()
        }
    }
    
    func setupTableView() {
        tableView.register(UINib(nibName: SectionItemPreviewCell.identifier, bundle: nil), forCellReuseIdentifier: SectionItemPreviewCell.identifier)
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.register(UINib(nibName: ReminderCell.identifier, bundle: nil), forCellReuseIdentifier: ReminderCell.identifier)
        tableView.register(UINib(nibName: SectionItemAdd.identifier, bundle: nil), forCellReuseIdentifier: SectionItemAdd.identifier)
        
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

    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
        
        tabBarController?.tabBar.isHidden = false
        
        isPreviewMusicPaused = UserDefaults.standard.bool(forKey: K.UserDefaults.previewMusicPaused)
        
        if !isPreviewMusicPaused {
            meditationService.playPreviewMusic()
        }
        
        previewPauseButton.setImage(UIImage(systemName: isPreviewMusicPaused ? "play.circle": "pause.circle"), for: .normal)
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
        let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelButtonPressed))
        
        navigationItem.leftBarButtonItem = cancelButton
    }
    
    private func addDoneButton() {
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonPressed))
        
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
        seshAlert.titleText = "Meditation Archivieren?"
        seshAlert.bodyText = "Möchtest du diese Meditation Archivieren?. Du siehst Sie dann nicht mehr unter Meditation sondern in den Einstellungen. Dort kannst du Sie dann endgültig Löschen, wenn du willst"
        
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
        
    func sectionHeaderMaster() -> UIView {
        let bounds = meditationHeader.bounds

        meditationHeader.removeFromSuperview()

        let meditationHeader = meditationHeader!
        
        let headerView = UIView(frame: bounds)
        
        meditationHeader.translatesAutoresizingMaskIntoConstraints = false

        headerView.addSubview(meditationHeader)

        NSLayoutConstraint.activate([
           // meditationHeader.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            meditationHeader.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 0.0),
            meditationHeader.leftAnchor.constraint(equalTo: headerView.leftAnchor, constant: 16),
            meditationHeader.rightAnchor.constraint(equalTo: headerView.rightAnchor, constant: -16)
        ])
   
        return headerView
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
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == K.Segues.goToMeditation {
            let vc = segue.destination as! MeditationViewController
            
            print("START")
            
//            vc.meditationService = container.resolve(MeditationService.self)
//            vc.disruptMeditationAlert = container.resolve(DisruptMeditationAlertViewController.self)
        }
    }
}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource  {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return masterHeader
        } else if section == 1 {
            return reminderHeader
        } else {
            return sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 3 {
            return 0
        }
        
        if section == 0 {
            return meditationHeader.frame.height
        } else {
            return reminderHeader?.frame.height ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let sections = meditationService.meditation.sections
                
        if indexPath.section == sectionMasterHeader {
            return 0
        } else if indexPath.section == sectionReminder {
            return 111
        } else {
            // TODO: Maybe should fix hardcoded values
            return indexPath.row == sections.count ? 88 : 53
        }
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == sectionListSection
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
            if sourceIndexPath.section == sectionListSection && destinationIndexPath.section == sectionListSection {
                let sourceSection = meditationService.meditation.sections[sourceIndexPath.row]
                
                meditationService.meditation.sections.remove(at: sourceIndexPath.row)
                meditationService.meditation.sections.insert(sourceSection, at: destinationIndexPath.row)
            }
        }
        
    
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        let sections = meditationService.meditation.sections
        
        if proposedDestinationIndexPath.row == sections.count || proposedDestinationIndexPath.section != sectionListSection {
            return sourceIndexPath
        }
        
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == sectionListSection
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            let meditation = meditationService.meditation
            
            if indexPath.section == sectionListSection {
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
        if section == 0 {
            return 0
        }
        
        if section <= 1 {
            return 1
        }
        
        if section == sectionListSection {
            return meditationService.meditation.sections.count + 1
        }
        
        return 1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            reminderCell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as? ReminderCell
            
            // TODO: Fill with data
            
            return reminderCell!
        } else if indexPath.section == sectionListSection {
            let sections = meditationService.meditation.sections
            
            if indexPath.row < sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: SectionItemPreviewCell.identifier, for: indexPath) as! SectionItemPreviewCell
                
                if indexPath.row < sections.count {
                    let section = sections[indexPath.row]
                    
                    cell.titleLabel.text = section.title
                    cell.valueLabel.text = section.value
                  }
                
                return cell
            } else {
                return sectionItemAdd
            }
        }
        
        return UITableViewCell(frame: CGRect.zero)

    }
}
