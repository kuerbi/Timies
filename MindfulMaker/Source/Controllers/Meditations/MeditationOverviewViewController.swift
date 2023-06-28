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
    
    var meditation = MeditationService.main
    
    var meditations: Results<MeditationObject>?
    
    var selectedMeditation: MeditationObject?
    
    let realm = try! Realm()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMeditations()
                        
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
        meditation.stopMusic()
        
        if let tabBarController = self.tabBarController, meditation.state == .finished {
            tabBarController.selectedIndex = 2
        }
    }
    
    @IBAction func createMeditationButtonPressed(_ sender: UIButton) {
        print("GOTO MEDITATION")
    }
    
    func loadMeditations() {
        meditations = realm.objects(MeditationObject.self)
    }
    
    func longPressedOnCell(cell: MeditationCell) {
        if let meditationObject = cell.meditationObject {
            meditation.initWithDataFromRealm(meditationObject)
            performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        
        if (segue.identifier == K.Segues.goToMeditationDetail) {
            let vc = segue.destination as! MeditationDetailViewController
            vc.meditationObject = selectedMeditation
            meditation.initWithDataFromRealm(selectedMeditation!)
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
        return meditations?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MeditationCell", for: indexPath) as! MeditationCell
        
        if let m = meditations?[indexPath.row] {
            cell.setMeditationObject(m)
            cell.longPressedAction = longPressedOnCell
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Handle cell selection
        
        if let meditationObject = meditations?[indexPath.row] {
            selectedMeditation = meditationObject
            
            performSegue(withIdentifier: K.Segues.goToMeditationDetail, sender: self)
        }
        
        
    }
}
