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
        tableView.register(UINib(nibName: "SectionItemPreviewCell", bundle: nil), forCellReuseIdentifier: "SectionItemEditPreviewCell")
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: "StatsCell")
        tableView.register(UINib(nibName: "ReminderCell", bundle: nil), forCellReuseIdentifier: "ReminderCell")
        tableView.register(UINib(nibName: "SectionItemAdd", bundle: nil), forCellReuseIdentifier: "SectionItemAdd")
        tableView.backgroundColor = .clear
        tableView.layer.masksToBounds = false
        // tableView.contentInset.bottom = startMeditationButton.frame.height
    }
    
    func setupTableViewDelegates() {
        if isEditing {
            meditationTableView = MeditationTableViewEdit(meditationDetailViewController: self, meditationCreatorService: meditationCreatorService!)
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
            tableView.contentInset.bottom = 0
        } else {
            navigationItem.leftBarButtonItem = nil
            navigationItem.rightBarButtonItem = editButton
            tableView.contentInset.bottom = startMeditationButton.frame.height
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
        
  
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        if (segue.identifier == K.Segues.openSectionEdit) {
            let vc = segue.destination as! SheetEditSectionViewController
            vc.section = selectedSection
        }
    }
}


