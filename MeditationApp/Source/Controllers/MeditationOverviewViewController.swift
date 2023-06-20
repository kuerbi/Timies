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
    var meditation = Meditation.main
    
    var meditations: Results<MeditationDTO>?
    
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
        
        meditation.mainSession = MeditationSection(name: "Meditation", duration: 15 * 60, soundUrl: Bundle.main.url(forResource: "boen-900g", withExtension: "mp3", subdirectory: "Assets/Sounds"))
        
        meditation.setSections([
            MeditationSection(name: "Vorbereitung", duration: 15, soundUrl: Bundle.main.url(forResource: "boen-300g", withExtension: "mp3", subdirectory: "Assets/Sounds"), type: .prepare),
            meditation.mainSession!,
        ])
    }
    
    func loadMeditations() {
        meditations = realm.objects(MeditationDTO.self)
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
            print("Open Meditation")
        } else {
            selectedRow = indexPath.row
        }
        
        print("Selected row: \(indexPath.row + 1)")
    }
}
