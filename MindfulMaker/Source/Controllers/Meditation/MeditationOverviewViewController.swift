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

final class MeditationOverviewViewController: UIViewController {
    static let storyboardID = "MeditationOverview"
    
    let container = SwinjectStoryboard.defaultContainer
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createMeditationButton: UIButton!
    
    // Dependencies
    var repository: MeditationRepository!
    var meditationService: MeditationService!
    
    var meditations: [Meditation] = []
    
    var selectedMeditation: Meditation = Meditation.empty()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        createMeditationButton.tintColor = UIColor(named: "MyGreen")
        createMeditationButton.alpha = 0.75
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // Got to History when we finished a meditation
        if let tabBarController = self.tabBarController, meditationService.state == .finished {
            tabBarController.selectedIndex = 2
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        navigationItem.hidesBackButton = true
        
        meditations = repository.getMeditations(isArchived: false)

        
        // TODO: It would be better if we only reload the table when something had changed
        tableView.reloadData()
        
        // No Sound
        meditationService.stopPreviewMusic()
        
        // It is here so that we always update the data
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: MeditationCell.identifier, bundle: nil), forCellReuseIdentifier: MeditationCell.identifier)
        tableView.backgroundColor = UIColor.clear
//        tableView.contentInset.bottom = createMeditationButton.frame.height + 24.0
        tableView.contentInset.bottom = 16
    }
    
    func longPressedOnCell(cell: MeditationCell) {
        selectedMeditation = cell.meditation
        
        if !cell.meditation.sections.isEmpty {
            performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
        } else {
            print("TODO SHOW INFO")
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == K.Segues.goToMeditation {
            let vc = segue.destination as! MeditationViewController
            
            container.resolve(MeditationService.self)?.meditation = selectedMeditation
            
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
        return 100.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MeditationCell.identifier, for: indexPath) as! MeditationCell
        
        cell.setMeditation(meditations[indexPath.row])
        cell.longPressedAction = longPressedOnCell
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
       // Meditation.global = meditations[indexPath.row]
        selectedMeditation = meditations[indexPath.row]
        performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
    }
}
