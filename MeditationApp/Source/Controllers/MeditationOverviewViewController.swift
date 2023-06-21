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
    @IBOutlet weak var meditateButton: GradientButton!
    
    var selectedRow: Int = 0
    var meditation = MeditationService.main
    
    var meditations: Results<MeditationObject>?
    
    let realm = try! Realm()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMeditations()

        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "MeditationCell", bundle: nil), forCellReuseIdentifier: "MeditationCell")
        tableView.backgroundColor = UIColor.clear
        
        let indexPath = IndexPath(row: 0, section: 0)
        
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .bottom)
        
        navigationController?.navigationBar.isHidden = false
        navigationItem.hidesBackButton = true
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    
    @IBAction func meditateButtonPressed(_ sender: GradientButton) {
        if let m = meditations?[selectedRow] {
            meditation.initWithMeditationDTO(m)
        }
                
        meditation.setSections([
            MeditationSection(
                name: "3 Sek Vorbereitung",
                duration: 3,
                type: .duration),
            MeditationSection(
                name: "Gong",
                soundUrl: Bundle.main.url(forResource: "boen-900g", withExtension: "mp3", subdirectory: "Assets/Sounds"),
                type: .sound),
            MeditationSection(
                name: "Meditation A",
                duration: 5,
                type: .duration),
            MeditationSection(
                name: "Duration 0",
                duration: 0,
                type: .duration),
            MeditationSection(
                name: "Duration 0",
                duration: 0,
                type: .duration),
            MeditationSection(
                name: "Duration 0",
                duration: 0,
                type: .duration),
            MeditationSection(
                name: "Duration 0",
                duration: 0,
                type: .duration),
            MeditationSection(
                name: "Duration 0",
                duration: 0,
                type: .duration),
            MeditationSection(
                name: "Duration 3",
                duration: 3,
                type: .duration),
            MeditationSection(
                name: "Duration 4",
                duration: 4,
                type: .duration),
            MeditationSection(
                name: "Gong 2",
                soundUrl: Bundle.main.url(forResource: "boen-300g", withExtension: "mp3", subdirectory: "Assets/Sounds"),
                type: .sound),
            MeditationSection(
                name: "Meditation B",
                duration: 10,
                type: .duration),
            MeditationSection(
                name: "Gong 3",
                soundUrl: Bundle.main.url(forResource: "boen-500g", withExtension: "mp3", subdirectory: "Assets/Sounds"),
                type: .sound),
        ])
    }
    
    func loadMeditations() {
        meditations = realm.objects(MeditationObject.self)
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
            cell.setData(m)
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
