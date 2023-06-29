//
//  MeditationOverviewViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit
import RealmSwift

class MeditationOverviewViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createMeditationButton: UIButton!
    
    let repository = MeditationRepositoryImpl()

    var meditationService = MeditationService.main
    
    var meditations: [Meditation] = []
    
    var selectedMeditation: Meditation?
    
    let realm = try! Realm()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        meditations = repository.getMeditations()
                        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "MeditationCell", bundle: nil), forCellReuseIdentifier: MeditationCell.identifier)
        tableView.backgroundColor = UIColor.clear
      
        // tableView.contentInset.bottom = createMeditationButton.frame.height + 24.0
        
        createMeditationButton.tintColor = UIColor(named: "MyGreen")
        createMeditationButton.alpha = 0.75
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        navigationItem.hidesBackButton = true
        
        // No Sound
        meditationService.stopMusic()
        
        if let tabBarController = self.tabBarController, meditationService.state == .finished {
            tabBarController.selectedIndex = 2
        }
    }
    
    @IBAction func createMeditationButtonPressed(_ sender: UIButton) {
        print("GOTO MEDITATION")
    }
    
    func longPressedOnCell(cell: MeditationCell) {
        meditationService.loadMeditationFrom(selectedMeditation: selectedMeditation)
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        if (segue.identifier == K.Segues.goToMeditationDetail) {
            let vc = segue.destination as! MeditationDetailViewController
            vc.meditation = selectedMeditation
                        
            meditationService.loadMeditationFrom(selectedMeditation: selectedMeditation)
        } else if (segue.identifier == K.Segues.goToMeditationCreate) {
            let vc = segue.destination as! MeditationDetailViewController
            vc.isEditing = true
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
        let cell = tableView.dequeueReusableCell(withIdentifier: "MeditationCell", for: indexPath) as! MeditationCell
        
        cell.setMeditation(meditations[indexPath.row])
        cell.longPressedAction = longPressedOnCell
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedMeditation = meditations[indexPath.row]
        performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
    }
}
