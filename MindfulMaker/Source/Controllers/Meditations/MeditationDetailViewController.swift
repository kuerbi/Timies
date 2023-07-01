//
//  MeditationDetailViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class MeditationDetailViewController: UIViewController {
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var editButton: UIBarButtonItem!
    @IBOutlet weak var previewPauseButton: UIButton!
    
    @IBOutlet var meditationHeader: UIStackView!
    
    let sectionMasterHeader = 0
    let sectionReminder = 1
    let sectionListSection = 2
    
    weak var reminderCell: ReminderCell?
    
    var reminderHeader: UIView!
    var sectionsHeader: UIView!
    var masterHeader: UIView!
    
    var meditation: Meditation = Meditation.empty()
    
    var meditationCreatorService: MeditationCreatorService = MeditationCreatorService.main
    
    let meditationService = MeditationService.main
        
    var selectedSection: MeditationSection?
    
    var isCreatingNew: Bool = false
    var isPreviewMusicPaused: Bool = false
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print(meditation.sections.count)
        
        if meditation.sections.count == 0 {
            startMeditationButton.isEnabled = false
        }
        
        if isEditing {
            setEditing(true)
        }
        
        if isCreatingNew {
            meditation = Meditation(title: "No Title", subtitle: "No Subtitle", sections: [])
        }
        
        meditationCreatorService.meditation = meditation
            
        reminderHeader = sectionHeader("Reminder")
        sectionsHeader = sectionHeader("Sections")
        masterHeader = sectionHeaderMaster()
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        startMeditationButton.isHidden = isEditing
        previewPauseButton.isHidden = isEditing
        
        setupTableView()
        reloadData()
    }
    
    private func reloadData() {
        titleLabel.text = meditation.title
        subtitleLabel.text = meditation.subtitle
        tableView.reloadData()
    }
    
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        reasonsBoxViewController.show(parentController: self, animated: false) {
            self.reloadData()
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if isCreatingNew {
            showReasonsBox()
        }
    }
    
    func setupTableView() {
        tableView.register(UINib(nibName: "SectionItemPreviewCell", bundle: nil), forCellReuseIdentifier: SectionItemPreviewCell.identifier)
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.register(UINib(nibName: "ReminderCell", bundle: nil), forCellReuseIdentifier: ReminderCell.identifier)
        tableView.register(UINib(nibName: "SectionItemAdd", bundle: nil), forCellReuseIdentifier: SectionItemAdd.identifier)
        
        tableView.setEditing(isEditing, animated: true)
        tableView.backgroundColor = .clear
        tableView.allowsSelectionDuringEditing = true
        tableView.contentInset.bottom = startMeditationButton.frame.height
        tableView.delegate = self
        tableView.dataSource = self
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
        MeditationService.main.meditation = meditation
        
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    
    @IBAction func editButtonPressed(_ sender: UIBarButtonItem) {
        setEditing(true)
        
        tableView.setEditing(isEditing, animated: true)
        
        startMeditationButton.isHidden = true
        previewPauseButton.isHidden = true
        
        meditationCreatorService.makeCopyOfMeditation()
        meditationService.stopPreviewMusic()
    }
    
    private func addCancelButton() {
        let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelButtonPressed))

        navigationItem.leftBarButtonItem = cancelButton
    }
    
    private func addDoneButton() {
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonPressed))
        
        navigationItem.rightBarButtonItem = doneButton
    }
    
    private func addEditButton() {
        let editButton = UIBarButtonItem(title: "Edit", style: .plain, target: self, action: #selector(editButtonPressed))
        
        navigationItem.rightBarButtonItem = editButton
    }
    
    
    func finishEditing() {
        setEditing(false)
        
        startMeditationButton.isHidden = false
        previewPauseButton.isHidden = false
        
        playOrPausePreviewMusic()

        tableView.setEditing(isEditing, animated: true)
        
        // When we finished a new editing the meditation is not new anymore
        isCreatingNew = false
        
        
        startMeditationButton.isEnabled = meditation.sections.count > 0
        reloadData()
    }
  
    @objc func cancelButtonPressed() {
        // TODO: Show a dialog that the user will lose the data
        
        meditationCreatorService.resetMeditation()
        
        if isCreatingNew {
            navigationController?.popViewController(animated: true)
        }
        
        finishEditing()
    }
    
    @objc func doneButtonPressed() {
        if isCreatingNew {
            meditationCreatorService.createMeditation()
        } else {
            meditationCreatorService.updateMeditation()
        }
        finishEditing()
    }
    
    override func setEditing(_ editing: Bool, animated: Bool = true) {
        super.setEditing(editing, animated: animated)
        
        if editing {
            addCancelButton()
            addDoneButton()
        } else {
            navigationItem.leftBarButtonItem = nil
            addEditButton()
        }
        
        reminderCell?.editButton.isHidden = !editing
        
        if tableView != nil {
            tableView.reloadData()
        }
    }
    
    func sectionHeader(_ text: String) -> UIView {
        let label = UILabel()
        
        label.text = text
        label.textColor = UIColor(named: "MyBlack")!
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: 40.0))
        containerView.addSubview(label)
                        
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: containerView.topAnchor),
            label.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        ])
                
        return containerView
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
    
    private func openEditSheetWith(section: MeditationSection?, sectionNumber: Int, action: MeditationAction, completion: @escaping (_ section: MeditationSection?)->Void) {
        let sheetController = NewOrEditSectionSheetViewController()
       
        sheetController.action = action
        sheetController.section = section
        sheetController.sectionNumber = sectionNumber
        sheetController.numSections = meditationCreatorService.meditation.sections.count
        
        sheetController.showSheet(animated: true, section: section, completion: completion)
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
        let sections = meditationCreatorService.meditation.sections
        
        if indexPath.section == sectionMasterHeader {
            return 0
        } else if indexPath.section == sectionReminder {
            return 111
        } else {
            return 53 + (isEditing && indexPath.row == sections.count ? 20 : 0)
        }
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == sectionListSection
    }
    
    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        return .none
    }
    
    func tableView(_ tableView: UITableView, shouldIndentWhileEditingRowAt indexPath: IndexPath) -> Bool {
        return false
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        guard destinationIndexPath.section == 2 else {  return  }
        
        let sections = meditationCreatorService.meditation.sections
                    
        if sourceIndexPath.row == sections.count {
            if sourceIndexPath.row != destinationIndexPath.row {
                // Insert new Section between elements
                openEditSheetWith(section: nil, sectionNumber: destinationIndexPath.row, action: .new) { section in
                    if section != nil {
                        // For testing
                        let newSection = MeditationSection.timer(duration: 15)
                        
                        self.meditationCreatorService.insertSectionAt(newSection, at: destinationIndexPath.row)
                        self.reloadData()
                    }
                }
            }
           
            tableView.reloadData()
        } else {
            if sourceIndexPath.section == sectionListSection && destinationIndexPath.section == sectionListSection {
                let cellToMove = meditationCreatorService.meditation.sections[sourceIndexPath.row]
                meditationCreatorService.meditation.sections.remove(at: sourceIndexPath.row)
                meditationCreatorService.meditation.sections.insert(cellToMove, at: destinationIndexPath.row)
            }
        }
        
    
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        let sections = meditationCreatorService.meditation.sections
        
        if proposedDestinationIndexPath.row == 0 || proposedDestinationIndexPath.row == sections.count || proposedDestinationIndexPath.section != sectionListSection {
            return sourceIndexPath
        }
        
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == sectionListSection && indexPath.row != 0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            let meditation = meditationCreatorService.meditation
            
            if indexPath.section == sectionListSection {
                if indexPath.row < meditation.sections.count {
                    selectedSection = meditation.sections[indexPath.row]
                    
                    // Edit a Section
                    openEditSheetWith(section: selectedSection, sectionNumber: indexPath.row, action: .edit) { section in
                        if section != nil {
                            // For testing
                            let newSection = MeditationSection.timer(duration: 15)
                            
                            print("HAS EDIT SECTION")
                            
                           // self.meditationCreatorService.insertSectionAt(newSection, at: destinationIndexPath.row)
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
            return meditationCreatorService.meditation.sections.count + (isEditing ? 1 : 0)
        }
        
        return 1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            reminderCell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as? ReminderCell
            
            // TODO: Fill with data
            
            return reminderCell!
        } else if indexPath.section == sectionListSection {
            let sections = meditationCreatorService.meditation.sections
            
            if indexPath.row < sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
                            
                if indexPath.row < sections.count {
                    let section = sections[indexPath.row]
                    
                    cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.title
                    cell.valueLabel.text = section.value
                  }
                
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: SectionItemAdd.identifier, for: indexPath) as! SectionItemAdd
                cell.pressedActionButton = {
                    let n = self.meditationCreatorService.meditation.sections.count
                    
                    // Create a new Section
                    self.openEditSheetWith(section: nil, sectionNumber: n, action: .new) { section  in
                        if section != nil {
                            // For testing
                            let newSection = MeditationSection.timer(duration: 30)
                            
                            self.meditationCreatorService.insertSectionAt(newSection, at: n)
                            self.reloadData()
                        }
                    }
                }
                return cell
            }
            
          

        }
        
        return UITableViewCell(frame: CGRect.zero)

    }
}
