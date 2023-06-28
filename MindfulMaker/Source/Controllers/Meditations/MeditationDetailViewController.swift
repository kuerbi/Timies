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
    
    var reminderHeader: UIView?
    var sectionsHeader: UIView?
    var masterHeader: UIView?
    
    var meditationObject: MeditationObject?
    
    var meditationCreatorService: MeditationCreatorService?
    
    let meditation = MeditationService.main
    
    var meditationTableView: MeditationTableView?
    
    var selectedSection: MeditationSectionObject?
    
    var isCreatingNew: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        meditationCreatorService = MeditationCreatorService(meditationObject: meditationObject)
        
        reminderHeader = sectionHeader("Reminder")
        sectionsHeader = sectionHeader("Sections")
        masterHeader = sectionHeaderMaster()
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        turnEditMode(on: isEditing)
        
        setupTableView()
        
        if let meditationObject = meditationObject {
            titleLabel.text = meditationObject.title
            subtitleLabel.text = meditationObject.subtitle
        }
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        if isCreatingNew {
            let reasonsBoxViewController = ReasonsBoxViewController()
            reasonsBoxViewController.show(parentController: self, animated: false) {
                self.tableView.reloadData()
            }
        }
    }
    
    func setupTableView() {
        tableView.register(UINib(nibName: "SectionItemPreviewCell", bundle: nil), forCellReuseIdentifier: "SectionItemPreviewCell")
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: "StatsCell")
        tableView.register(UINib(nibName: "ReminderCell", bundle: nil), forCellReuseIdentifier: "ReminderCell")
        tableView.register(UINib(nibName: "SectionItemAdd", bundle: nil), forCellReuseIdentifier: "SectionItemAdd")
        tableView.backgroundColor = .clear
        tableView.layer.masksToBounds = false
        tableView.allowsSelectionDuringEditing = true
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
        turnEditMode(on: isEditing)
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
        turnEditMode(on: isEditing)
        
        if isCreatingNew {
            navigationController?.popViewController(animated: true)
        }
    }
  
    @objc func cancelButtonPressed() {
        // TODO: Show a dialog that the user will lose the data
        finishEditing()
    }
    
    @objc func doneButtonPressed() {
        // TODO: Save Meditation
        finishEditing()
    }
    
    func turnEditMode(on editModeOn: Bool) {
        if editModeOn {
            addCancelButton()
            addDoneButton()
            tableView.contentInset.bottom = 0
        } else {
            navigationItem.leftBarButtonItem = nil
            navigationItem.rightBarButtonItem = editButton
            tableView.contentInset.bottom = startMeditationButton.frame.height
        }
        
        startMeditationButton.isHidden = editModeOn
        tableView.setEditing(editModeOn, animated: true)
        tableView.reloadData()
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

extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource  {
    func numberOfSections(in tableView: UITableView) -> Int {
        return tableView.isEditing ? 4 : 3
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == 2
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
        
        if sourceIndexPath.section == 2 && destinationIndexPath.section == 2 {
            let cellToMove = meditationCreatorService!.sections[sourceIndexPath.row]
            meditationCreatorService!.sections.remove(at: sourceIndexPath.row)
            meditationCreatorService!.sections.insert(cellToMove, at: destinationIndexPath.row)
        }
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        if proposedDestinationIndexPath.row == 0 || proposedDestinationIndexPath.section != 2 {
            return sourceIndexPath
        }
        
        // Allow moving to the proposed destination index path for other rows
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == 2 && indexPath.row != 0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            if indexPath.section == 3 || indexPath.section == 2 {
                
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
        
        if section == 2 {
            return meditationCreatorService!.sections.count
        }
        
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            
            cell.editButton.isHidden = false
            
            return cell
        } else if indexPath.section == 2 {
            
            // TODO: Refactor me!
            if isEditing {
                
                if indexPath.row < meditationCreatorService!.sections.count {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
                    
                    cell.cleanDesign()
                    
                    if let section = meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                        cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                        cell.valueLabel.text = section.value
                    }
                    
                    if let lastRow = meditationObject?.sectionObjects.count {
                        if indexPath.row == 0 {
                            cell.applyDesignForFirstCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        } else if indexPath.row == lastRow - 1 {
                            cell.applyDesignForLastCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        }
                    }
                    
                    return cell
                }
                
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
                
                if let section = meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                    cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                    cell.valueLabel.text = section.value
                    cell.titleLabel.textColor = UIColor(named: "MyBlack")
                    cell.valueLabel.textColor = UIColor(named: "MyBlack")
                    
                    cell.cleanDesign()
                    
                    if let lastRow = meditationObject?.sectionObjects.count {
                        if indexPath.row == 0 {
                            cell.applyDesignForFirstCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        } else if indexPath.row == lastRow - 1 {
                            cell.applyDesignForLastCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        }
                    }
                }
                
                return cell
            }
            
          
        } else if indexPath.section == 3 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemAdd", for: indexPath) as! SectionItemAdd
                
                return cell
        }
                
        return UITableViewCell(frame: CGRect.zero)

    }
}
