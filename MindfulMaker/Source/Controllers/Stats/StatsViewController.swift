//
//  HistoryViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit
import RealmSwift
import SwinjectStoryboard

final class StatsViewController: UIViewController {
    static let storyboardID = "StatsView"
        
    @IBOutlet weak var tableView: UITableView!
    
    var sessionRepository: MeditationSessionRepository!
    var meditationService: MeditationService!
    
    var sessions: [MeditationSession] = []
    var stats: MeditationStats = MeditationStats.empty()
    
    let dateFormatter = DateFormatter()
    
    var statsHeader: UIView?
    var historyHeader: UIView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        dateFormatter.dateFormat = "date_format".localized()
        
        statsHeader = UIView()
        historyHeader = Helpers.sectionHeader("History".localized(), view: view)
    }
    
    private func setupTableView() {
        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: HistoryCell.identifier, bundle: nil), forCellReuseIdentifier: HistoryCell.identifier)
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.separatorColor = .none
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        
        DispatchQueue.main.async {
            self.sessions = self.sessionRepository.loadAllSessions()
            self.stats = self.sessionRepository.loadStats()
            self.tableView.reloadData()
        }
        
        // so that we don't go back to history again
        meditationService.changeState(.none)
    }
}

extension StatsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if section == 0 {
            return 1
        } else {
            return sessions.count
        }
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return statsHeader
        } else {
            return historyHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
       
        if section == 1 {
            return historyHeader?.frame.height ?? 0
        }
        
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if indexPath.section == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: StatsCell.identifier, for: indexPath) as! StatsCell
            
            cell.lastMeditatedLabel.text = stats.lastMeditatedValue
            cell.sessionLabel.text = stats.sessionValue
            cell.totalMeditationTimeLabel.text = stats.totalMeditationTimeValue

            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: HistoryCell.identifier, for: indexPath) as! HistoryCell
            let session = sessions[indexPath.row]
            
            cell.dateLabel.text = dateFormatter.string(from: session.startDate)
            cell.durationLabel.text = Utils.toMinuteOrSecondsString(session.duration)
            
            switch session.mood {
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
           
            
            return cell
        }
        

    }
}
