//
//  HistoryViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.04.24.
//

import UIKit
import RealmSwift
import SwinjectStoryboard

class HistoryViewController: UIViewController {
    static let storyboardID = "HistoryView"
    
    @IBOutlet weak var tableView: UITableView!
    
    var sessionRepository: SessionRepository!
    var meditationService: MeditationService!
    
    var sessions: [MeditationSession] = []
    let dateFormatter = DateFormatter()
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        dateFormatter.dateFormat = "date_time_format".localized()
    }
    
    private func setupTableView() {
        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: HistoryCell.identifier, bundle: nil), forCellReuseIdentifier: HistoryCell.identifier)
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.separatorColor = .none
        tableView.separatorStyle = .none
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        
        DispatchQueue.main.async {
            self.sessions = self.sessionRepository.loadAllSessions()
            self.tableView.reloadData()
        }
        
        // so that we don't go back to history again
        meditationService.changeState(.none)
    }
}

extension HistoryViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sessions.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return HistoryCell.height
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HistoryCell.identifier, for: indexPath) as! HistoryCell
        
        let session = sessions[indexPath.row]
        
        cell.configure(with: session, dateFormatter: dateFormatter)
        
        return cell
    
        

    }
}
