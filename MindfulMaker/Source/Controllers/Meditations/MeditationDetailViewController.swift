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
    
    @IBOutlet var meditationHeader: UIStackView!
    
    weak var reminderCell: ReminderCell?
    
    var reminderHeader: UIView!
    var sectionsHeader: UIView!
    var masterHeader: UIView!
    
    var meditationObject: MeditationObject?
    
    var meditationCreatorService: MeditationCreatorService?
    
    let meditation = MeditationService.main
        
    var selectedSection: MeditationSection?
    
    var isCreatingNew: Bool = false
    
    let sectionListSection = 2
    
    override var isEditing: Bool {
        didSet {
            turnEditMode(on: isEditing)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        meditationCreatorService = MeditationCreatorService(meditationObject: meditationObject)
        
        reminderHeader = sectionHeader("Reminder")
        sectionsHeader = sectionHeader("Sections")
        masterHeader = sectionHeaderMaster()
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        startMeditationButton.isHidden = isEditing
        
        setupTableView()
        
        if let meditationObject = meditationObject {
            titleLabel.text = meditationObject.title
            subtitleLabel.text = meditationObject.subtitle
        }
        
    }
    
    private func showReasonsBox() {
        let reasonsBoxViewController = ReasonsBoxViewController()
        reasonsBoxViewController.show(parentController: self, animated: false) {
            self.tableView.reloadData()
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
        tableView.reloadData()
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
        
        meditation.playFirstMusic()
    }
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {    
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    
    @IBAction func editButtonPressed(_ sender: UIBarButtonItem) {
        isEditing = true
        tableView.setEditing(isEditing, animated: true)
        startMeditationButton.isHidden = true
        meditationCreatorService!.makeCopyOfSections()
    }
    
    private func addCancelButton() {
        let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelButtonPressed))

        navigationItem.leftBarButtonItem = cancelButton
    }
    
    private func addDoneButton() {
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonPressed))
        
        navigationItem.rightBarButtonItem = doneButton
    }
    
    
    func finishEditing() {
        isEditing = false
        
        startMeditationButton.isHidden = false

        tableView.setEditing(isEditing, animated: true)
    }
  
    @objc func cancelButtonPressed() {
        // TODO: Show a dialog that the user will lose the data
        finishEditing()
        
        meditationCreatorService!.resetSectionsToPreviousState()
        tableView.reloadData()
        
        if isCreatingNew {
            navigationController?.popViewController(animated: true)
        }
    }
    
    @objc func doneButtonPressed() {
        // TODO: Save Meditation
        meditationCreatorService?.saveMeditation()
        tableView.reloadData()
        
        finishEditing()
    }
    
    func turnEditMode(on editModeOn: Bool) {
        if editModeOn {
            addCancelButton()
            addDoneButton()
            
        } else {
            navigationItem.leftBarButtonItem = nil
            navigationItem.rightBarButtonItem = editButton
        }
        
        reminderCell?.editButton.isHidden = !editModeOn
    }
    
    func updateValues(meditationReason: MeditationReason?) {
        titleLabel.text = meditationReason?.title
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
        meditationHeader.removeFromSuperview()

        let meditationHeader = meditationHeader!
                
        let headerView = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: 100))
        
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
        
  
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        if (segue.identifier == K.Segues.openSectionEdit) {
            let vc = segue.destination as! SheetEditSectionViewController
            vc.section = selectedSection
        }
    }
}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource  {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if indexPath.section == 2 {
//            if indexPath.row == 0 {
//                (cell as! SectionItemPreviewCell).applyDesignForFirstCell(cellBounds: cell.bounds)
//            } else {
//                if let lastRow = meditationObject?.sectionObjects.count, indexPath.row == lastRow - 1 {
//                    let previewCell = (cell as! SectionItemPreviewCell)
//                    previewCell.isLastCell = true
//                    previewCell.applyDesignForLastCell(cellBounds: cell.bounds)
//                }
//            }
//        }
//    }
    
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
        guard destinationIndexPath.section != 2 && destinationIndexPath.row != 0 else {
            // Prevent moving other rows to the position of the first row
            return
        }
    
        if sourceIndexPath.section == sectionListSection && destinationIndexPath.section == sectionListSection {
            let cellToMove = meditationCreatorService!.sections[sourceIndexPath.row]
            meditationCreatorService!.sections.remove(at: sourceIndexPath.row)
            meditationCreatorService!.sections.insert(cellToMove, at: destinationIndexPath.row)
        }
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        if proposedDestinationIndexPath.row == 0 || proposedDestinationIndexPath.section != sectionListSection {
            return sourceIndexPath
        }
        
        // Allow moving to the proposed destination index path for other rows
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == sectionListSection && indexPath.row != 0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            if indexPath.section == sectionListSection {
                if indexPath.row < meditationCreatorService!.sections.count {
                    selectedSection = meditationCreatorService!.sections[indexPath.row]
                } else {
                    selectedSection = nil
                }
                
                performSegue(withIdentifier: K.Segues.openSectionEdit, sender: self)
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
            return meditationCreatorService!.sections.count
        }
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            reminderCell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as? ReminderCell
            
            return reminderCell!
        } else if indexPath.section == sectionListSection {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
            
            if indexPath.row < meditationCreatorService!.sections.count {
                if let section = meditationCreatorService?.sections[indexPath.row] {
                   cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                    cell.valueLabel.text = section.value
                }
              }
            
            return cell

        }
        
        return UITableViewCell(frame: CGRect.zero)

    }
}
