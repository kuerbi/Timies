//
//  MeditationOverviewViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit
import RealmSwift

class MeditationOverviewViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var createMeditationButton: UIButton!
    
    var selectedRow: Int = 0
    var meditation = MeditationService.main
    
    var meditations: Results<MeditationObject>?
    
    let realm = try! Realm()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMeditations()
        
        let indexPath = IndexPath(row: selectedRow, section: 0)
                
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "MeditationCell", bundle: nil), forCellReuseIdentifier: "MeditationCell")
        tableView.backgroundColor = UIColor.clear
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .bottom)
        tableView.contentInset.bottom = createMeditationButton.bounds.height + 25.0
        
        createMeditationButton.tintColor = UIColor(named: "PositiveGradient")
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        navigationItem.hidesBackButton = true
        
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
        
        if(selectedRow == indexPath.row) {
            // TODO: Open the meditation
        } else {
            selectedRow = indexPath.row
        }
    }
}
