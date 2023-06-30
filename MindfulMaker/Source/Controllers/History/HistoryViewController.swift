//
//  HistoryViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit
import RealmSwift

class HistoryViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    let repository = MeditationSessionRepositoryImpl()
    
    var sessions: [MeditationSession] = []
    var stats: MeditationStats = MeditationStats.empty()
    
    let dateFormatter = DateFormatter()
    
    var statsHeader: UIView?
    var historyHeader: UIView?
            
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        statsHeader = UIView()
        historyHeader = sectionHeader("History")
    }
    
    private func setupTableView() {
        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "HistoryCell", bundle: nil), forCellReuseIdentifier: HistoryCell.identifier)
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.separatorColor = .none
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        sessions = repository.loadAllSessions()
        stats = repository.loadStats()
        
        tableView.reloadData()
        
        // so that we don't go back to history again
        meditation.changeState(.none)
    }
    
    // TODO: Duplicate Code also in MeditationDetailViewController
    func sectionHeader(_ text: String) -> UIView {
        let label = UILabel()
        
        label.text = text
        label.textColor = UIColor(named: "MyBlack")!
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: 40.0))
        containerView.addSubview(label)
                        
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: containerView.topAnchor),
            label.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        ])
        
        return containerView
    }
}

extension HistoryViewController: UITableViewDataSource, UITableViewDelegate {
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
            let cell = tableView.dequeueReusableCell(withIdentifier: "StatsCell", for: indexPath) as! StatsCell
            
            cell.lastMeditatedLabel.text = stats.lastMeditatedValue
            cell.sessionLabel.text = stats.sessionValue
            cell.totalMeditationTimeLabel.text = stats.totalMeditationTimeValue

            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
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
