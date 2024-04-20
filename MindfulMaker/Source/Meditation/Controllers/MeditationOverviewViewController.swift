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
    
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createMeditationButton: UIButton!
    
    // Dependencies
    var repository: MeditationRepository!
    var meditationService: MeditationService!
    
    var meditations: [Meditation] = []
    
    var selectedMeditation: Meditation = Meditation.empty() {
        didSet {
            container.resolve(MeditationService.self)?.meditation = selectedMeditation
        }
    }
    
    let preloadViewController = PreloadViewController()
    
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
         
        meditations = repository.getMeditations(isArchived: false)
        
        // reload table after we have the data for meditations
        tableView.reloadData()
        
        // No Sound
        meditationService.stopPreviewMusic()
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: MeditationCell.identifier, bundle: nil), forCellReuseIdentifier: MeditationCell.identifier)
        tableView.backgroundColor = UIColor.clear
        tableView.contentInset.bottom = 16
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    func startMeditation(cell: MeditationCell) {
        selectedMeditation = cell.meditation
        
        if !cell.meditation.sections.isEmpty {
            let meditationService = container.resolve(MeditationService.self)!
           
          //  meditationService.meditation = selectedMeditation
            
            if meditationService.hasLoads() {
                present(preloadViewController, animated: false) {
                    let measureA = Date().timeIntervalSince1970
                    meditationService.preloadAllAudioSections()
                    let measureB = Date().timeIntervalSince1970
                    let wait = min(1.5, measureB - measureA)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + wait) {
                        self.performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
                        self.preloadViewController.dismiss(animated: false)
                    }
                }
            } else {
                self.performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
            }
    
            
        } else {
            let toast = Toast.text("Zero Sections".localized())
            toast.show()
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == K.Segues.goToMeditation {
            let vc = segue.destination as! MeditationViewController
                        
            vc.meditationService = container.resolve(MeditationService.self)
            
        } else if (segue.identifier == K.Segues.goToMeditationDetail) {
            let vc = segue.destination as! MeditationDetailViewController
            
            container.resolve(MeditationService.self)?.meditation = selectedMeditation
            
            vc.meditationService = container.resolve(MeditationService.self)!
        }
        else if (segue.identifier == K.Segues.goToMeditationCreate) {
            let vc = segue.destination as! MeditationDetailViewController
            
            container.resolve(MeditationService.self)?.meditation = Meditation.empty()

            vc.meditationService = container.resolve(MeditationService.self)!
            
            vc.isCreatingNew = true
        }
    }
}

//MARK: - TableView
extension MeditationOverviewViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditations.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return MeditationCell.height
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MeditationCell.identifier, for: indexPath) as! MeditationCell
        
        cell.setMeditation(meditations[indexPath.row])
        
        cell.didTapOnMeditationEdit = {
            self.selectedMeditation = self.meditations[indexPath.row]
            self.performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.startMeditation(cell: tableView.cellForRow(at: indexPath) as! MeditationCell)
    }
}
