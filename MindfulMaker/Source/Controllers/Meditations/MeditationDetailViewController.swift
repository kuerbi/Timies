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
    
    var meditationObject: MeditationObject?
    
    let meditation = MeditationService.main
    
    var meditationTableView: MeditationTableView?
    
    var isCreatingNew: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()

        reminderHeader = sectionHeader("Reminder")
        sectionsHeader = sectionHeader("Sections")
        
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
        tableView.backgroundColor = .clear
        tableView.layer.masksToBounds = false
        tableView.contentInset.bottom = startMeditationButton.frame.height
    }
    
    func setupTableViewDelegates() {
        if isEditing {
            meditationTableView = MeditationTableViewEdit(meditationDetailViewController: self)
        } else {
            meditationTableView = MeditationTableViewView(meditationDetailViewController: self)
        }
        
        tableView.delegate = meditationTableView
        tableView.dataSource = meditationTableView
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
        } else {
            navigationItem.leftBarButtonItem = nil
            navigationItem.rightBarButtonItem = editButton
        }
        
        setupTableViewDelegates()
        startMeditationButton.isHidden = editModeOn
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
}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return sectionHeaderMaster()
        } else if section == 1 {
            return reminderHeader
        } else {
            return sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0 {
            return meditationHeader.frame.height
        } else {
            return reminderHeader?.frame.height ?? 0
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 0
        }
        
        return section <= 1 ? 1 : meditationObject?.sectionObjects.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            
            
            cell.editButton.isHidden = !isEditing
            
            return cell
        } else if indexPath.section == 2 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
            
            if let section = meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                cell.valueLabel.text = section.value
                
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

        return UITableViewCell()
    }
    
    
}
