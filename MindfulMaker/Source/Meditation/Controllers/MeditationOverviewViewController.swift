//
//  MeditationOverviewViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit
import RealmSwift
import SwinjectStoryboard
import Swinject
import Toast

final class MeditationOverviewViewController: MasterViewController {
    static let storyboardID = "MeditationOverview"
    
    let preloadViewController = PreloadViewController()
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createMeditationButton: UIButton!
    
    // Dependencies
    var meditationService: MeditationService!
    // TODO:
    var prepareMeditationService: PrepareMeditationService = PrepareMeditationService()
    
    var timiesDataService: (any TimiesDataService)!
    
    var selectedMeditation: Meditation = Meditation.empty() {
        didSet {
            container.resolve(MeditationService.self)?.meditation = selectedMeditation
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        setupTableView()
        
        createMeditationButton.tintColor = UIColor(named: "MyGreen")
        createMeditationButton.alpha = 0.75
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        navigationItem.hidesBackButton = true
                 
        timiesDataService?.load(isArchived: false)
        
        // reload table after we have the data for meditations
        tableView.reloadData()
        
        // No Sound
        meditationService.stopPreviewMusic()
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.dragDelegate = self
        tableView.register(UINib(nibName: MeditationCell.identifier, bundle: nil), forCellReuseIdentifier: MeditationCell.identifier)
        tableView.backgroundColor = UIColor.clear
        tableView.contentInset.bottom = 16
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    func startMeditation(_ meditation : Meditation) {
        selectedMeditation = meditation
        
        if !meditation.sections.isEmpty {
            if meditationService.hasLoads() {
                present(preloadViewController, animated: false) {
                    let measureA = Date().timeIntervalSince1970
                    self.meditationService.preloadAllAudioSections()
                    let measureB = Date().timeIntervalSince1970
                    let wait = min(1.5, measureB - measureA)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + wait) {
                        if self.prepareMeditationService.hasPrepare() {
                            self.performSegue(withIdentifier: K.Segues.goToPrepareMeditation, sender: self)
                        } else {
                            self.performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
                        }
                        self.preloadViewController.dismiss(animated: false)
                    }
                }
            } else {
                if prepareMeditationService.hasPrepare() {
                    self.performSegue(withIdentifier: K.Segues.goToPrepareMeditation, sender: self)
                } else {
                    self.performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
                }
            }
    
            
        } else {
            let toast = Toast.text("Zero Timer".localized())
            toast.show()
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == K.Segues.goToMeditation {
            let vc = segue.destination as! MeditationViewController
            
            vc.meditationService = container.resolve(MeditationService.self)
        } else if (segue.identifier == K.Segues.goToMeditationDetail) {
            let vc = segue.destination as! MeditationDetailViewController
            
            vc.timiesDataService?.meditation = selectedMeditation
            vc.meditationService = container.resolve(MeditationService.self)!
        }
        else if (segue.identifier == K.Segues.goToMeditationCreate) {
            let vc = segue.destination as! MeditationDetailViewController
            
            vc.meditationService = container.resolve(MeditationService.self)!
            
            vc.isCreatingNew = true
        } else if (segue.identifier == K.Segues.goToPrepareMeditation) {
            let vc = segue.destination as! PrepareMeditationViewController
            
            vc.meditation = selectedMeditation
        }
    }
}

//MARK: - TableView
extension MeditationOverviewViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return timiesDataService.data!.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return MeditationCell.height
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MeditationCell.identifier, for: indexPath) as! MeditationCell
        
        cell.configure(with: (timiesDataService.data![indexPath.row]))
        
        cell.didTapOnGong = {
            self.selectedMeditation = self.timiesDataService.data![indexPath.row]
            
            self.startMeditation(self.selectedMeditation)
           // self.performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // self.startMeditation(timiesDataService.data![indexPath.row])
        selectedMeditation = timiesDataService.data![indexPath.row]
        self.performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
    }
}

//MARK: - UITableViewDragDelegate
extension MeditationOverviewViewController: UITableViewDragDelegate {
    func tableView(_ tableView: UITableView, itemsForBeginning session: UIDragSession, at indexPath: IndexPath) -> [UIDragItem] {
        return [UIDragItem(itemProvider: NSItemProvider())]
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        timiesDataService?.reorder(from: sourceIndexPath.row, to: destinationIndexPath.row)
        tableView.reloadData()
    }
}
