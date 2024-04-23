////
////  NewOrEditSectionSheetViewController.swift
////  MindfulMaker
////
////  Created by Michael Golenia on 30.06.23.
////
//
//import UIKit
//import SwinjectStoryboard
//
//enum MeditationAction {
//    case edit
//    case new
//}
//
//// @deprecated
//final class SectionChangerSheetViewController: MasterViewController, UISheetPresentationControllerDelegate {
//    typealias CompletionSection = ((_ section: MeditationSection?) -> Void)?
//    
//    let container = SwinjectStoryboard.defaultContainer
//    
//    @IBOutlet weak var sectionLabel: UILabel!
//    @IBOutlet weak var commandButton: BorderedButton!
//    @IBOutlet weak var deleteSectionButton: BorderedButton!
//    @IBOutlet weak var containerView: UIView!
//    @IBOutlet weak var tableContainerView: UIView!
//
//    @IBOutlet weak var playPreviewButton: UIButton!
//    
//    var tableView: UITableView!
//    var sectionChangerView: SectionChangerView!
//    var meditationService: MeditationService
//    var selectedIndexPath: IndexPath?
//    
//    let animationDuration = 0.25
//    
//    // the passed in section
//    var inputSection: MeditationSection
//    
//    // the new section
//    var outputSection: MeditationSection
//    
//    var sectionNumber: Int
//    var numSections: Int
//    var action: MeditationAction
//        
//    var completion: CompletionSection!
//    
//    var possibleSections: [MeditationSection]!
//    
//    var isPreviewPlaying: Bool = false
//    
//    init(section: MeditationSection, meditationService: MeditationService, action: MeditationAction, sectionNumber: Int, numSections: Int) {
//        self.inputSection = section
//        self.action = action
//        self.sectionNumber = sectionNumber
//        self.numSections = numSections
//        self.outputSection = self.inputSection
//        self.meditationService = meditationService
//        
//        super.init(nibName: Self.identifier, bundle: Bundle(for: SectionChangerSheetViewController.self))
//        
//        possibleSections = [
//            MeditationSection.timer(duration: inputSection.duration),
//            MeditationSection.pause(duration: inputSection.duration),
//            MeditationSection.sound(ressource: inputSection.ressource, source: inputSection.source),
//            MeditationSection.music(ressource: inputSection.ressource, source: inputSection.source),
//        ]
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        setupSheetPresentationController()
//        setupTableView()
//        changeSectionChangerView(inputSection)
//        setupView()
//    }
//    
//    private func setupSheetPresentationController() {
//        sheetPresentationController?.detents = [.large()]
//        sheetPresentationController?.delegate = self
//        sheetPresentationController?.selectedDetentIdentifier = .large
//        sheetPresentationController?.presentingViewController.isModalInPresentation = true
//    }
//    
//    private func setupTableView() {
//        tableView = UITableView()
//        tableContainerView.addSubview(tableView)
//        tableContainerView.backgroundColor = .clear
//        tableView.frame = tableContainerView.bounds
//        tableView.separatorStyle = .none
//        tableView.delegate = self
//        tableView.dataSource = self
//        tableView.layer.borderWidth = 2.0
//        tableView.layer.borderColor = UIColor.tintColor.cgColor
//        tableView.layer.cornerRadius = 12
//        
//        if !inputSection.isEmpty() {
//            hideTableView()
//        }
//    }
//   
//    private func setupView() {
//        containerView.backgroundColor = .clear
//        
//        // Zeige den Vorschau button an
//        playPreviewButton.isHidden = !(self.inputSection.type == .music || self.inputSection.type == .sound || self.inputSection.type == .affirmation)
//        
//        sectionLabel.text = String(format: "section_x/x".localized(), (sectionNumber + 1), (numSections + (action == .new ? 1 : 0)))
//        commandButton.imageView?.transform = CGAffineTransform(rotationAngle: .pi / 2)
//
//        commandButton.setText(inputSection.title)
//        
//        if action == .new {
//            deleteSectionButton.isHidden = true
//        }
//    }
//    
//    private func sectionChangerChangedValue(_ section: MeditationSection) {
//        outputSection = section
//        possibleSections[outputSection.type.rawValue] = section
//        
//        // Spiele Audio wenn der Benutzer es aus der Liste ausgewählt hat.
//        if section.isAudio() && isPreviewPlaying {
//            meditationService.audioService.stopAll()
//            playAudioFrom(section: outputSection)
//        }
//    }
//    
//    private func changeSectionChangerView(_ section: MeditationSection) {
//        containerView.subviews.first?.removeFromSuperview()
//        
//        switch section.type {
//            case .timer:
//                sectionChangerView = SectionChangerTimerView(section: section)
//            case .pause:
//                sectionChangerView = SectionChangerTimerView(section: section)
//            case .sound:
//                sectionChangerView = container.resolve(SectionChangerSoundView.self, argument: section)
//            case .music:
//                sectionChangerView = SectionChangerMusicView(section: section)
//            default:
//                sectionChangerView = SectionChangerView(section: section)
//        }
//        
//        if !section.isAudio() {
//            meditationService.audioService.stopAll()
//        }
//        
//        playPreviewButton.isHidden = !section.isAudio()
//        
//        sectionChangerView.changedValue = sectionChangerChangedValue
//        
//        sectionChangerView.translatesAutoresizingMaskIntoConstraints = false
//        containerView.addSubview(sectionChangerView)
//        
//        NSLayoutConstraint.activate([
//            sectionChangerView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
//            sectionChangerView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//            sectionChangerView.topAnchor.constraint(equalTo: containerView.topAnchor),
//            sectionChangerView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
//            sectionChangerView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
//            sectionChangerView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
//        ])
//                
//        containerView.layoutIfNeeded()
//    }
//    
//    private func changeSectionCommand(_ section: MeditationSection) {
//        commandButton.setText(section.title)
//        changeSectionChangerView(section)
//    }
//        
//    @IBAction func deleteSectionButtonPressed(_ sender: UIButton) {
//        meditationService.delete(section: inputSection)
//        
//        completion!(nil)
//        dismiss(animated: true)
//    }
//    
//    @IBAction func commandButtonPressed(_ sender: BorderedButton) {
//        toggleTableView()
//    }
//    
//    
//    @IBAction func playPreviewButtonPressed(_ sender: UIButton) {
//        if !isPreviewPlaying {
//            // Change Button Value
//            sender.setTitle("Stop Preview".localized(), for: .normal)
//            
//            // Play the Audio
//            playAudioFrom(section: outputSection)
//    
//            isPreviewPlaying = true
//        } else {
//            sender.setTitle("Play Preview".localized(), for: .normal)
//
//            meditationService.audioService.stopAudio(playerType: .sound)
//            
//            isPreviewPlaying = false
//        }
//    }
//    
//    private func playAudioFrom(section: MeditationSection) {
//        if section.ressource != "Silence" {
//            meditationService.audioService.loadSound(ressource: section.ressource, playerType: .sound, isLocal: true)
//            meditationService.audioService.playSound(playerType: .sound, useFade: false)
//        } else {
//            meditationService.audioService.stopAll()
//        }
//    }
//    
//    func showSheet(animated: Bool, completion: @escaping (_ section: MeditationSection?)->Void) {
//        self.completion = completion
//        
//        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//           let window = windowScene.windows.first,
//           let rootViewController = window.rootViewController {
//           rootViewController.present(self, animated: animated, completion: nil)
//        }
//    }
//    
//    @IBAction func saveButtonPressed(_ sender: UIButton) {
//        dismiss(animated: true)
//        meditationService.audioService.stopAll()
//        completion!(outputSection)
//    }
//    
//    @IBAction func cancelButtonPressed(_ sender: UIButton) {
//        dismiss(animated: true)
//        
//        meditationService.audioService.stopAll()
//        
//        completion!(nil)
//    }
//}
//
////MARK: - TableView Specific Methods
//extension SectionChangerSheetViewController: UITableViewDelegate, UITableViewDataSource {
//    private func hideTableView() {
//        UIView.animate(withDuration: animationDuration) {
//            var frame = self.tableView.frame
//            frame.size.height = 0
//            self.tableView.alpha = 1.0
//            self.tableView.frame = frame
//            self.tableView.alpha = 0.0
//            self.tableView.layoutIfNeeded()
//            
//            Timer.scheduledTimer(withTimeInterval: self.animationDuration, repeats: false) { timer in
//                self.tableView.isHidden = true
//            }
//        }
//    }
//    
//    private func showTableView() {
//        tableView.isHidden = false
//        tableView.frame.size.height = 0
//        
//        UIView.animate(withDuration: animationDuration) {
//            var frame = self.tableView.frame
//            frame.size.height = self.tableContainerView.frame.size.height
//            self.tableView.alpha = 1.0
//            self.tableView.frame = frame
//            self.view.layoutIfNeeded()
//        }
//    }
//    
//    private func toggleTableView() {
//        tableView.isHidden ? showTableView() : hideTableView()
//    }
//    
//    private func select(cell: UITableViewCell) {
//        cell.accessoryType = .checkmark
//    }
//    
//    private func selectRow(indexPath: IndexPath) {
//        if let selectedIndexPath = selectedIndexPath, let previousSelectedCell = tableView.cellForRow(at: selectedIndexPath) {
//          previousSelectedCell.accessoryType = .none
//        }
//
//        if let cell = tableView.cellForRow(at: indexPath) {
//          select(cell: cell)
//          selectedIndexPath = indexPath
//        }
//    }
//    
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        selectRow(indexPath: indexPath)
//        
//        changeSectionCommand(possibleSections[indexPath.row])
//        
//        hideTableView()
//    }
//
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return possibleSections.count
//    }
//    
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 44
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let section = possibleSections[indexPath.row]
//        let cell = UITableViewCell(style: .default, reuseIdentifier: "test")
//        
//        var content = cell.defaultContentConfiguration()
//        
//        content.text = section.title
//        content.textProperties.color = UIColor.tintColor
//                
//        cell.contentConfiguration = content
//                
//        cell.selectionStyle = .blue
//             
//        
//        return cell
//    }
//    
//    // Select
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if inputSection.type == .timer && indexPath.row == 0 {
//            select(cell: cell)
//            selectedIndexPath = indexPath
//            return
//        }
//        
//        if inputSection.type == .pause && indexPath.row == 1 {
//            select(cell: cell)
//            selectedIndexPath = indexPath
//            return
//        }
//        
//        if inputSection.type == .sound && indexPath.row == 2 {
//            select(cell: cell)
//            selectedIndexPath = indexPath
//            return
//        }
//        
//        if inputSection.type == .music && indexPath.row == 3 {
//            select(cell: cell)
//            selectedIndexPath = indexPath
//            return
//        }
//    }
//}
