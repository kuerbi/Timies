//
//  HistoryViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 23.06.23.
//

import UIKit
import RealmSwift
import SwinjectStoryboard

final class StatsViewController: MasterViewController {
    static let storyboardID = "StatsView"
        
    @IBOutlet weak var tableView: UITableView!
    
    var statsRepository: StatsRepository!
    var meditationService: MeditationService!
    
    var stats: MeditationStats = MeditationStats.empty()
    
    let dateFormatter = DateFormatter()
        
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        
        dateFormatter.dateFormat = "date_time_format_at".localized()
    }
    
    private func setupTableView() {
        tableView.backgroundColor = UIColor.clear
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: StatsCell.identifier, bundle: nil), forCellReuseIdentifier: StatsCell.identifier)
        tableView.separatorColor = .none
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        
        DispatchQueue.main.async {
            self.stats = self.statsRepository.loadStats()
            self.tableView.reloadData()
        }
        
        // so that we don't go back to history again
        meditationService.changeState(.none)
    }
}

extension StatsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return StatsCell.height
    }
        
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: StatsCell.identifier, for: indexPath) as! StatsCell
        
        cell.configure(with: stats)
        
        return cell
    }
}
