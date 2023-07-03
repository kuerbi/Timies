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
    var section: MeditationSection?
    
    // the new section
    var newSection: MeditationSection?
    
    var sectionNumber = 0
    var numSections = 0
    var action: MeditationAction!
    var tableViewHeight: CGFloat = 0
        
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    let sections: [MeditationSection] = [
        MeditationSection.pause(duration: 0),
        MeditationSection.timer(duration: 0),
        MeditationSection.sound(path: "", source: .local),
        MeditationSection.music(path: "", source: .local),
    ]
        
    init() {
        super.init(nibName: "NewOrEditSectionSheetViewController", bundle: Bundle(for: NewOrEditSectionSheetViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateSectionChangerView(section!)
        
        setupTableView()
        
        sectionLabel.text = "Section \(sectionNumber + 1) / \(numSections + (action == .new ? 1 : 0))"
        
        commandButton.imageView?.transform = CGAffineTransform(rotationAngle: .pi / 2)
        
        setupSheetPresentationController()
                        
        if action == .new {
            deleteSectionButton.isHidden = true
        }
    }
    
    private func setupSectionChangerView() {
        sectionChangerView = SectionChangerView()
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
    
    private func sectionChangerChangedValue(_ section: MeditationSection) {
        print(section.type)
        print(section.duration)
    }
    
    private func updateSectionChangerView(_ section: MeditationSection) {
        containerView.subviews.first?.removeFromSuperview()
        
        switch section.type {
            case .timer:
                sectionChangerView = SectionChangerTimerView()
            case .pause:
                sectionChangerView = SectionChangerTimerView()
            case .sound:
                sectionChangerView = SectionChangerSoundView()
            case .music:
                sectionChangerView = SectionChangerSoundView()
            default:
                sectionChangerView = SectionChangerView()
        }
        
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
        
        // view.layoutIfNeeded()
    }
    
    @IBAction func deleteSectionButtonPressed(_ sender: UIButton) {
        if let section = section {
            MeditationCreatorService.main.delete(section: section)
            completion!(nil)
            dismiss(animated: true)
        }
    }
    
    
    @IBAction func commandButtonPressed(_ sender: BorderedButton) {
        toggleTableView()
    }
    
        
    func showSheet(animated: Bool, section: MeditationSection?, completion: @escaping (_ section: MeditationSection?)->Void) {
        self.completion = completion
        self.section = section
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TEST
        newSection = MeditationSection(type: .timer, duration: 100, source: .local, path: "")
        
        completion!(newSection)
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TODO: RETURN THE SAME SECTION
        completion!(nil)
    }
    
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
}

extension NewOrEditSectionSheetViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let selectedIndexPath = selectedIndexPath, let previousSelectedCell = tableView.cellForRow(at: selectedIndexPath) {
          previousSelectedCell.accessoryType = .none
        }

        // Set accessoryType on the newly selected cell
        if let cell = tableView.cellForRow(at: indexPath) {
          cell.accessoryType = .checkmark
          selectedIndexPath = indexPath
        }

        newSection = sections[indexPath.row]
        
        changeSectionCommand(newSection!)
        
        hideTableView()
    }
}

extension NewOrEditSectionSheetViewController: UITableViewDataSource {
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
}
