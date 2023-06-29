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
    
    var meditationSessions: Results<MeditationSessionObject>?
    let dateFormatter = DateFormatter()
    
    var statsHeader: UIView?
    var historyHeader: UIView?
    
    let realm = try! Realm()
    
    let repository = MeditationStatsRepositoryImpl()
    
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadMeditationSessions()

        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "HistoryCell", bundle: nil), forCellReuseIdentifier: HistoryCell.identifier)
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.separatorColor = .none
        
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        statsHeader = UIView()
        historyHeader = sectionHeader("History")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        
        // so that we don't go back to history again
        meditation.changeState(.none)
    }
    
    func loadMeditationSessions() {
        // TODO: Use Repository
        meditationSessions = realm.objects(MeditationSessionObject.self).sorted(byKeyPath: "startDate", ascending: false)
        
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
            return meditationSessions?.count ?? 0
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
            
            cell.lastMeditatedLabel.text = repository.getLastMeditated()
            cell.sessionLabel.text = repository.getNumbersOfSessions()
            cell.totalMeditationTimeLabel.text = repository.getTotalMeditationTime()

            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HistoryCell", for: indexPath) as! HistoryCell
            
            if let meditationSession = meditationSessions?[indexPath.row] {
                cell.dateLabel.text = dateFormatter.string(from: meditationSession.startDate)
                cell.durationLabel.text = Utils.toMinuteOrSecondsString(meditationSession.duration)
                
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
}
