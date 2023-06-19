//
//  MeditationOverviewViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit



class MeditationOverviewViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var meditateButton: GradientButton!
    
    var selectedRow: Int = -1
    var meditation = Meditation.main
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "MeditationCell", bundle: nil), forCellReuseIdentifier: "MeditationCell")
        tableView.backgroundColor = UIColor.clear
        
        let indexPath = IndexPath(row: 2, section: 0)
        
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .bottom)
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
    }
    
    
    @IBAction func meditateButtonPressed(_ sender: GradientButton) {
        print("JOOO MEDITATE")
        
        meditation.mainSession = MeditationSection(name: "Meditation", duration: 60, soundUrl: Bundle.main.url(forResource: "boen-900g", withExtension: "mp3", subdirectory: "Assets/Sounds"))
        
        meditation.setSessions([
            MeditationSection(name: "Vorbereitung", duration: 15, soundUrl: Bundle.main.url(forResource: "boen-300g", withExtension: "mp3", subdirectory: "Assets/Sounds"), type: .prepare),
            meditation.mainSession!,
        ])
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
}

//MARK: - TableView
extension MeditationOverviewViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
          return 15
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MeditationCell", for: indexPath) as! MeditationCell
        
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
