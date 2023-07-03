//
//  NewOrEditSectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 30.06.23.
//

import UIKit

enum MeditationAction {
    case edit
    case new
}

private class SheetPresentationController: UIPresentationController {
    override var shouldRemovePresentersView: Bool {
        return true
    }
}

class NewOrEditSectionSheetViewController: UIViewController, UISheetPresentationControllerDelegate {
    static let nibName = "NewOrEditSectionSheetViewController"
    typealias CompletionSection = ((_ section: MeditationSection?) -> Void)?
    
    @IBOutlet weak var sectionLabel: UILabel!
    @IBOutlet weak var commandButton: BorderedButton!
    @IBOutlet weak var deleteSectionButton: BorderedButton!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var tableContainerView: UIView!
    
    var tableView: UITableView!
    
    var sectionChangerView: SectionChangerView!
    
    var selectedIndexPath: IndexPath?
    
    let animationDuration = 0.25
    
    // the passed in section
    var inputSection: MeditationSection
    
    // the new section
    var outputSection: MeditationSection
    
    var sectionNumber: Int
    var numSections: Int
    var action: MeditationAction
        
    var completion: CompletionSection!
    
    let sections: [MeditationSection] = [
        MeditationSection.timer(duration: 0),
        MeditationSection.pause(duration: 0),
        MeditationSection.sound(path: "", source: .local),
        MeditationSection.music(path: "", source: .local),
    ]
        
    init(section: MeditationSection, action: MeditationAction, sectionNumber: Int, numSections: Int) {
        self.inputSection = section
        self.action = action
        self.sectionNumber = sectionNumber
        self.numSections = numSections
        self.outputSection = self.inputSection
        
        super.init(nibName: Self.nibName, bundle: Bundle(for: NewOrEditSectionSheetViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupSheetPresentationController()
        setupTableView()
        updateSectionChangerView(inputSection)
        setupView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        
    }
    
    private func setupSheetPresentationController() {
        sheetPresentationController?.detents = [.large(), .medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .large
        sheetPresentationController?.presentingViewController.isModalInPresentation = true
    }
    
    private func setupTableView() {
        tableView = UITableView()
        tableContainerView.addSubview(tableView)
        tableContainerView.backgroundColor = .clear
        tableView.frame = tableContainerView.bounds
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.layer.borderWidth = 2.0
        tableView.layer.borderColor = UIColor.tintColor.cgColor
        tableView.layer.cornerRadius = 12
        

        if !inputSection.isEmpty() {
            hideTableView()
        }
    }
   
    private func setupView() {
        sectionLabel.text = "Section \(sectionNumber + 1) / \(numSections + (action == .new ? 1 : 0))"
        commandButton.imageView?.transform = CGAffineTransform(rotationAngle: .pi / 2)

        commandButton.setText(inputSection.title)
        
        var row: Int = 0
        
        if action == .new {
            deleteSectionButton.isHidden = true
        }
    }
    
    private func sectionChangerChangedValue(_ section: MeditationSection) {
        print(section.type)
        print(section.duration)
    }
    
    private func updateSectionChangerView(_ section: MeditationSection) {
        containerView.subviews.first?.removeFromSuperview()
        
        switch section.type {
            case .timer:
                sectionChangerView = SectionChangerTimerView(section: section)
            case .pause:
                sectionChangerView = SectionChangerTimerView(section: section)
            case .sound:
                sectionChangerView = SectionChangerSoundView(section: section)
            case .music:
                sectionChangerView = SectionChangerSoundView(section: section)
            default:
                sectionChangerView = SectionChangerView(section: section)
        }
        
        sectionChangerView.changedValue = sectionChangerChangedValue
        
        sectionChangerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(sectionChangerView)
        
        NSLayoutConstraint.activate([
            sectionChangerView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            sectionChangerView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            sectionChangerView.topAnchor.constraint(equalTo: containerView.topAnchor),
            sectionChangerView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            sectionChangerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            sectionChangerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        ])
                
        containerView.layoutIfNeeded()
    }
    
    private func changeSectionCommand(_ section: MeditationSection) {
        commandButton.setText(section.title)
        updateSectionChangerView(section)
    }
        
    @IBAction func deleteSectionButtonPressed(_ sender: UIButton) {
        MeditationCreatorService.main.delete(section: inputSection)
        completion!(nil)
        dismiss(animated: true)
    }
    
    @IBAction func commandButtonPressed(_ sender: BorderedButton) {
        toggleTableView()
    }
    
    func showSheet(animated: Bool, section: MeditationSection, completion: @escaping (_ section: MeditationSection?)->Void) {
        self.completion = completion
        self.inputSection = section
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TEST
        outputSection = MeditationSection(type: .timer, duration: 100, source: .local, path: "")
        
        completion!(outputSection)
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TODO: RETURN THE SAME SECTION
        completion!(nil)
    }
}

extension NewOrEditSectionSheetViewController: UITableViewDelegate, UITableViewDataSource {
    private func hideTableView() {
        UIView.animate(withDuration: animationDuration) {
            var frame = self.tableView.frame
            frame.size.height = 0
            self.tableView.alpha = 1.0
            self.tableView.frame = frame
            self.tableView.alpha = 0.0
            self.tableView.layoutIfNeeded()
            
            Timer.scheduledTimer(withTimeInterval: self.animationDuration, repeats: false) { timer in
                self.tableView.isHidden = true
            }
        }
    }
    
    private func showTableView() {
        tableView.isHidden = false
        tableView.frame.size.height = 0
        
        UIView.animate(withDuration: animationDuration) {
            var frame = self.tableView.frame
            frame.size.height = self.tableContainerView.frame.size.height
            self.tableView.alpha = 1.0
            self.tableView.frame = frame
            self.view.layoutIfNeeded()
        }
    }
    
    private func toggleTableView() {
        tableView.isHidden ? showTableView() : hideTableView()
    }
    
    
    private func select(cell: UITableViewCell) {
        cell.accessoryType = .checkmark
    }
    
    private func selectRow(indexPath: IndexPath) {
        if let selectedIndexPath = selectedIndexPath, let previousSelectedCell = tableView.cellForRow(at: selectedIndexPath) {
          previousSelectedCell.accessoryType = .none
        }

        if let cell = tableView.cellForRow(at: indexPath) {
          select(cell: cell)
          selectedIndexPath = indexPath
        }

        outputSection = sections[indexPath.row]
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       selectRow(indexPath: indexPath)
        
        changeSectionCommand(outputSection)
        
        hideTableView()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sections.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 44
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = sections[indexPath.row]
        let cell = UITableViewCell(style: .default, reuseIdentifier: "test")
        
        var content = cell.defaultContentConfiguration()
        
        content.text = section.title
        content.textProperties.color = UIColor.tintColor
                
        cell.contentConfiguration = content
                
        cell.selectionStyle = .blue
             
        
        return cell
    }
    
    // Select
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if inputSection.type == .timer && indexPath.row == 0 {
            select(cell: cell)
            selectedIndexPath = indexPath
            return
        }
        
        if inputSection.type == .pause && indexPath.row == 1 {
            select(cell: cell)
            selectedIndexPath = indexPath
            return
        }
        
        if inputSection.type == .sound && indexPath.row == 2 {
            select(cell: cell)
            selectedIndexPath = indexPath
            return
        }
        
        if inputSection.type == .music && indexPath.row == 3 {
            select(cell: cell)
            selectedIndexPath = indexPath
            return
        }
    }
}
