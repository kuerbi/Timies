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

class NewOrEditSectionSheetViewController: UIViewController, UISheetPresentationControllerDelegate, UIPickerViewDataSource, UIPickerViewDelegate {
    @IBOutlet weak var sectionLabel: UILabel!
    @IBOutlet weak var pickerView: UIPickerView!
    @IBOutlet weak var commandButton: BorderedButton!
    @IBOutlet weak var deleteSectionButton: BorderedButton!
    
    @IBOutlet weak var tableViewHeightContraint: NSLayoutConstraint!
    
    
    @IBOutlet weak var tableView: UITableView!
    
    let data: [Int] = [1,2,3,4,5,6,7]

    var section: MeditationSection?
    var selectedSection: MeditationSection?
    
    var sectionNumber = 0
    var numSections = 0
    var action: MeditationAction!
    var tableViewHeight: CGFloat = 0
        
    var completion: ((_ section: MeditationSection?) -> Void)?
    
    let sections: [MeditationSection] = [
        MeditationSection.timer(duration: 0),
        MeditationSection.sound(path: "", source: .local),
        MeditationSection.music(path: "", source: .local)
    ]
        
    init() {
        super.init(nibName: "NewOrEditSectionSheetViewController", bundle: Bundle(for: NewOrEditSectionSheetViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        sectionLabel.text = "Section \(sectionNumber + 1) / \(numSections)"
        
        pickerView.delegate = self
        pickerView.dataSource = self
        
        setupSheetPresentationController()
        setupTableView()
                        
        if action == .new {
            deleteSectionButton.isHidden = true
        }
        
        tableViewHeight = setupTableViewHeight()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableViewHeight = setupTableViewHeight()
    }
    
    
    private func setupTableViewHeight() -> CGFloat {
        var totalHeight: CGFloat = 0
        
        for indexPath in tableView.indexPathsForVisibleRows ?? [] {
            totalHeight += tableView.rectForRow(at: indexPath).height
        }

        tableView.frame.size.height = totalHeight
                
        return totalHeight
    }
    
    private func setupSheetPresentationController() {
        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .medium
        sheetPresentationController?.presentingViewController.isModalInPresentation = true
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.layer.borderWidth = 2.0
        tableView.layer.borderColor = UIColor.tintColor.cgColor
        tableView.layer.cornerRadius = 12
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
    

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return "\(data[row]) min"
    }
    
    
    @IBAction func saveButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TEST
        section = MeditationSection(type: .timer, duration: 100, source: .local, path: "")
        
        completion!(section)
    }
    
    @IBAction func cancelButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
        
        // TODO: RETURN THE SAME SECTION
        completion!(nil)
    }
    
    private func hideTableView() {
        UIView.animate(withDuration: 0.5) {
            self.tableView.isHidden = true
            self.tableView.layoutIfNeeded()
        }
        
        // Not workign as expected:
//
//            var frame = self.tableView.frame
//            frame.size.height = 0
//            self.tableView.frame = frame
//            self.view.layoutIfNeeded()
//
//            Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { timer in
//                self.tableView.isHidden = true
//            }
//        }
    }
    
    private func showTableView() {
        self.tableView.isHidden = false
        self.tableView.frame.size.height = 0
        
        UIView.animate(withDuration: 0.5) {
            var frame = self.tableView.frame
            frame.size.height = self.tableViewHeight
            self.tableView.frame = frame
            self.view.layoutIfNeeded()
        }
    }
    
    private func toggleTableView() {
        tableView.isHidden ? showTableView() : hideTableView()
    }
    
    private func changeSectionCommand(_ section: MeditationSection) {
        commandButton.setText(section.title)
    }
}

extension NewOrEditSectionSheetViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        selectedSection = sections[indexPath.row]
        
        changeSectionCommand(selectedSection!)
        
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
