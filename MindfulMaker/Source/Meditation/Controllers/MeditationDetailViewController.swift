//
//  MeditationDetailViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit
import SwinjectStoryboard
import BottomSheet

final class MeditationDetailViewController: MasterViewController {
    static let storyboardID = "MeditationDetail"

    enum TableViewSections: Int {
        case general
        case sections
    }
        
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var previewPauseButton: UIButton!
        
    weak var generalCell: GeneralCell?
    
    var sectionsHeader: UIView!
    var generalHeader: UIView!
    
    var meditationService: MeditationService!
        
    var timiesDataService: (any TimiesDataService)!
    
    // TODO:
    var prepareMeditationService: PrepareMeditationService = PrepareMeditationService()

    var selectedSection: MeditationSection?
    
    var sectionItemAdd: SectionItemAdd!
    
    var isCreatingNew: Bool = false
    var isPreviewMusicPaused: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        startMeditationButton.contentVerticalAlignment = .fill
        startMeditationButton.contentHorizontalAlignment = .fill
        startMeditationButton.configuration?.imagePadding = .zero
        
        setupTableView()
        
        startMeditationButton.isEnabled = timiesDataService?.meditation?.sections.count != 0
        
        addEditButton()
        
        generalHeader = Helpers.sectionHeader("General".localized(), view: view)
        sectionsHeader = Helpers.sectionHeader("Actions".localized(), view: view)
        
        self.meditationService.audioService.stopAll()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = true
        
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
                
        isPreviewMusicPaused = UserDefaults.standard.bool(forKey: K.UserDefaults.previewMusicPaused)
        
        if isCreatingNew {
            timiesDataService?.meditation = Meditation.empty()
            setEditing(true, animated: false)
        }
        
        previewPauseButton.setImage(UIImage(systemName: isPreviewMusicPaused ? "play.circle": "pause.circle"), for: .normal)
    }
    
    override func setEditing(_ editing: Bool, animated: Bool = true) {
        super.setEditing(editing, animated: animated)
        
        tableView.setEditing(editing, animated: true)
        
        if editing {
            timiesDataService?.makeCopyOfMeditation()
            
            meditationService.stopPreviewMusic()
            
            addCancelButton()
            addDoneButton()
            
            sectionItemAdd.showWithAnimation()
            startMeditationButton.hideWithAnimation()
            previewPauseButton.hideWithAnimation()
            SectionItemPreviewCell.lastCell?.stopPreview()
        } else {
            navigationItem.leftBarButtonItems = nil
            addEditButton()
            sectionItemAdd.hideWithAnimation()
            startMeditationButton.showWithAnimation()
            previewPauseButton.showWithAnimation()
            
            playOrPausePreviewMusic()
            
            isCreatingNew = false
        }
        
        startMeditationButton.isEnabled = timiesDataService?.meditation?.sections.count ?? 0 > 0
    }
    
    private func reloadData() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            self.tableView.reloadData()
        }
    }
        
    func setupTableView() {
        tableView.register(UINib(nibName: SectionItemPreviewCell.identifier, bundle: nil), forCellReuseIdentifier: SectionItemPreviewCell.identifier)
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.register(UINib(nibName: SectionItemAdd.identifier, bundle: nil), forCellReuseIdentifier: SectionItemAdd.identifier)
        tableView.register(UINib(nibName: GeneralCell.identifier, bundle: nil), forCellReuseIdentifier: GeneralCell.identifier)
        
        tableView.backgroundColor = .clear
        tableView.allowsSelectionDuringEditing = true
        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        
        sectionItemAdd = tableView.dequeueReusableCell(withIdentifier: SectionItemAdd.identifier) as? SectionItemAdd
        sectionItemAdd.isHidden = true
        sectionItemAdd.pressedActionButton = {
            guard let meditation = self.timiesDataService?.meditation else { return }
            
            let sectionNumber = meditation.sections.count
            
            self.showSectionSheet(section: nil, position: sectionNumber)
        }
    }

    @IBAction func previewPauseButtonPressed(_ sender: UIButton) {
        let userDefaults = UserDefaults.standard
        
        userDefaults.setValue(!isPreviewMusicPaused, forKey: K.UserDefaults.previewMusicPaused)
        
        isPreviewMusicPaused = !isPreviewMusicPaused
        
        sender.setImage(UIImage(systemName: isPreviewMusicPaused ? "play.circle": "pause.circle"), for: .normal)
        
        playOrPausePreviewMusic()
    }
    
    private func playOrPausePreviewMusic() {
//        print(#function)
//        isPreviewMusicPaused ? meditationService.stopPreviewMusic() : meditationService.playPreviewMusic()
    }
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {
        if let meditation = timiesDataService.meditation {
            meditationService.meditation = meditation
            
            if prepareMeditationService.hasPrepare() {
                performSegue(withIdentifier: K.Segues.goToPrepareMeditation, sender: self)
            } else {
                performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
            }
        }
    }
    
    @objc func editButtonPressed(_ sender: UIBarButtonItem) {
        setEditing(true)
    }
    
    
    private func addCancelButton() {
        let cancelButton = UIBarButtonItem(title: "Cancel".localized(), style: .plain, target: self, action: #selector(cancelButtonPressed))
        
        navigationItem.leftBarButtonItem = cancelButton
    }
    
    
    private func addDoneButton() {
        let doneButton = UIBarButtonItem(title: "Done".localized(), style: .plain, target: self, action: #selector(doneButtonPressed))
        
        navigationItem.rightBarButtonItems = nil
        navigationItem.rightBarButtonItem = doneButton
    }
    
    
    private func addEditButton() {
        let editButton = UIBarButtonItem(image: UIImage(systemName: "pencil"), style: .plain, target: self, action: #selector(editButtonPressed))

        let archiveButton =  UIBarButtonItem(image: UIImage(systemName: "archivebox"), style: .plain, target: self, action: #selector(archiveButtonPressed))
        
        navigationItem.rightBarButtonItems = [ editButton, archiveButton ]
    }
    
    private func cancelChanges() {
        timiesDataService?.resetTimie()
        
        if isCreatingNew {
            self.navigationController?.popToRootViewController(animated: true)
        }
        
        setEditing(false)
        reloadData()
    }
    
    @objc func cancelButtonPressed() {
        if ((timiesDataService?.hasChanges) != nil) {
            let alertView = SeshAlertViewController()
            
            alertView.yesPressed = cancelChanges
            alertView.show()
        } else {
            if isCreatingNew {
                navigationController?.popViewController(animated: true)
            }
            
            cancelChanges()
        }

    }
    
    @objc func archiveButtonPressed() {
        let seshAlert = SeshAlertViewController()
        seshAlert.show()
                
        seshAlert.titleText = "archive_meditation_title".localized()
        seshAlert.bodyText =  "archive_meditation_body".localized()
        
        seshAlert.yesPressed = {
            self.timiesDataService?.archiveMeditation()
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    
    @objc func doneButtonPressed() {
        timiesDataService?.createOrUpdateMeditation(update: !isCreatingNew) { needsPremium in
            if (needsPremium) {
                let vc = BuyPremiumDialogViewController()
                
                present(vc, animated: true)
                
                vc.finished = { hasPurchased in
                    if (!hasPurchased) {
                        self.cancelChanges()
                    }
                }
                
                vc.configure(body: "meditation_length_premium_body".localized())
            }
        }
        
        setEditing(false)
    }

    private func showSectionSheet(section: MeditationSection?, position: Int) {
        let update = section != nil
        
        let sheet = SectionOverviewSheetViewController(
            inputSection: section,
            sectionPosition: position,
            onDismiss: {
                self.reloadData()
            }) { section, position in
                if let section = section {
                    if (update) {
                        self.timiesDataService?.updateSectionAt(section, at: position)
                    } else {
                        self.timiesDataService?.insertSectionAt(section, at: position)
                    }
                }
            }
    
        // TODO: Sollte auf ipad in ein fenster angezeigt werden
        presentBottomSheetInsideNavigationController(
            viewController: sheet,
            configuration: .init(
                cornerRadius: K.cornerRadius,
                pullBarConfiguration: .default,
                shadowConfiguration: .default
            )
        )
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        if (segue.identifier == K.Segues.goToPrepareMeditation) {
            let vc = segue.destination as! PrepareMeditationViewController
            
            vc.meditation = meditationService.meditation
        }
    }
}


//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource  {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == TableViewSections.general.rawValue {
            return generalHeader
        } else {
            return sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == TableViewSections.sections.rawValue {
            return sectionsHeader?.frame.height ?? 0
        } else if section == TableViewSections.general.rawValue {
            return generalHeader?.frame.height ?? 0
        }
        
        return 0.0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        guard let sections = timiesDataService?.meditation?.sections else { return 0.0 }
                
        if indexPath.section == TableViewSections.general.rawValue {
            return 44.0
        } else {
            return indexPath.row == sections.count ? 72 : 53
        }
    }
    
    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        let sections = timiesDataService!.meditation!.sections
        
        return indexPath.row < sections.count ? .delete : .none
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            guard let section = timiesDataService?.meditation?.sections[indexPath.row] else { return }
            
            timiesDataService?.delete(section: section)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    func tableView(_ tableView: UITableView, shouldIndentWhileEditingRowAt indexPath: IndexPath) -> Bool {
        return false
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        guard destinationIndexPath.section == 1 else {  return  }
        
        let sections = timiesDataService!.meditation!.sections
        
        // TODO: Change design if the sourceIndexPath was the last row
        
        if sourceIndexPath.row == sections.count {
            if sourceIndexPath.row != destinationIndexPath.row {
                // Insert new Section between elements
                showSectionSheet(section: nil, position: destinationIndexPath.row)
            }
        } else {
            if sourceIndexPath.section == TableViewSections.sections.rawValue && destinationIndexPath.section == TableViewSections.sections.rawValue {
                let sourceSection = timiesDataService!.meditation!.sections[sourceIndexPath.row]
                
                timiesDataService?.meditation?.sections.remove(at: sourceIndexPath.row)
                timiesDataService?.meditation?.sections.insert(sourceSection, at: destinationIndexPath.row)
               
                // ugly solution. but it works. it fix a design issues, means. when we don't reload the table and we
                // swaped the last cell (which has a shadow) with another cell the shadow is not more on the last cell
                if !tableView.hasUncommittedUpdates {
                    tableView.reloadData()
                }
            }
        }
        
    
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        if let sections = timiesDataService?.meditation?.sections {
            if proposedDestinationIndexPath.row == sections.count || proposedDestinationIndexPath.section != TableViewSections.sections.rawValue {
                return sourceIndexPath
            }
            
        }
   
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == TableViewSections.sections.rawValue
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditing {
            let meditation = timiesDataService!.meditation!
            let sections = meditation.sections
            
            if indexPath.section == TableViewSections.sections.rawValue {
                if indexPath.row < sections.count {
                    selectedSection = sections[indexPath.row]
                    showSectionSheet(section: selectedSection, position: indexPath.row)
                } else {
                    selectedSection = nil
                }
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section <= 0 ? 1 : (timiesDataService.meditation?.sections.count ?? 1) + 1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == TableViewSections.general.rawValue {
            generalCell = tableView.dequeueReusableCell(withIdentifier: GeneralCell.identifier, for: indexPath) as? GeneralCell
            
            generalCell?.configure(with: timiesDataService.meditation)
            
            if isCreatingNew && timiesDataService.meditation!.sections.count == 0 {
                generalCell?.titleTextField.becomeFirstResponder()
            }
            
            return generalCell!
        } else if indexPath.section == TableViewSections.sections.rawValue {
            let sections = timiesDataService!.meditation!.sections
                        
            if indexPath.row < sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: SectionItemPreviewCell.identifier, for: indexPath) as! SectionItemPreviewCell
                
                if indexPath.row < sections.count {
                    let section = sections[indexPath.row]
                    
                    cell.configure(with: section)
                  }
                
                return cell
            } else {
                return sectionItemAdd
            }
        }
        
        return UITableViewCell(frame: CGRect.zero)
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if indexPath.section == TableViewSections.sections.rawValue {
            let cell = (cell as? SectionItemPreviewCell)
            let sections = timiesDataService.meditation!.sections
            
            if sections.count > 1 {
                if indexPath.row == 0 {
                    cell?.applyDesignForFirstCell()
                } else if indexPath.row == sections.count - 1 {
                    cell?.applyDesignForLastCell()
                }
            } else {
                cell?.applyDesignForOnlyOneCell()
            }
        }
    }
}
