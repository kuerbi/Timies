//
//  HistoryViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit
import RealmSwift

class HistoryViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var infoLabel: UILabel!
    
    var meditationSessions: Results<MeditationSessionObject>?
    let dateFormatter = DateFormatter()
    
    let realm = try! Realm()
    
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMeditationSessions()

        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "HistoryCell", bundle: nil), forCellReuseIdentifier: "HistoryCell")
        tableView.separatorColor = .none
        tableView.separatorColor = UIColor.clear
        
        dateFormatter.dateFormat = "yyyy-MM-dd"
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        
        if let meditationSessions = meditationSessions {
            infoLabel.isHidden = meditationSessions.count > 0
        }
        
        // so that we don't go back to history again
        meditation.changeState(.none)
    }
    
    func loadMeditationSessions() {
        meditationSessions = realm.objects(MeditationSessionObject.self).sorted(byKeyPath: "startDate", ascending: false)
        
    }
}

extension HistoryViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditationSessions?.count ?? 0
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 84.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
        
        if let meditationSession = meditationSessions?[indexPath.row] {
            cell.dateLabel.text = dateFormatter.string(from: meditationSession.startDate)
            cell.durationLabel.text = Utils.toMinuteOrSecondsString(meditationSession.totalDuration)
            
            switch meditationSession.mood {
                case .unknown:
                    cell.moodImage.image = nil
                
                case .okay:
                    cell.moodImage.image = UIImage(named: "mood-okay")
                
                case .good:
                    cell.moodImage.image = UIImage(named: "mood-good")

                case .happy:
                    cell.moodImage.image = UIImage(named: "mood-happy")

                case .veryhappy:
                    cell.moodImage.image = UIImage(named: "mood-very_happy")
            }
        }
        
        return cell
    }
}
