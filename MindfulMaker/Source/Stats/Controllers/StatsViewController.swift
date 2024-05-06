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
    
    var models: [StatsItemModel]?
        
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
        tableView.register(UINib(nibName: StatsItemCell.identifier, bundle: nil), forCellReuseIdentifier: StatsItemCell.identifier)
        tableView.separatorColor = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        
        DispatchQueue.main.async {
            self.stats = self.statsRepository.loadStats()
            self.models = [
                StatsItemModel(
                    title: "First Meditation".localized(),
                    value: Utils.noneYetOrDate(self.stats.firstMeditation)
                ),
                StatsItemModel(
                    title: "Last Meditated".localized(),
                    value: Utils.noneYetOrDate(self.stats.lastMeditated)
                ),
                StatsItemModel(
                    title: "Total Meditation Time".localized(),
                    value: Utils.toHourOrMinuteOrSecondsString(Seconds(self.stats.totalMeditationTime))
                ),
                StatsItemModel(
                    title: "Last Session Duration".localized(),
                    value: "\(Utils.toHourOrMinuteOrSecondsString(Seconds(self.stats.lastSessionDuration)))"
                ),
                StatsItemModel(
                    title: "Longest Session Duration".localized(),
                    value: "\(Utils.toHourOrMinuteOrSecondsString(Seconds(self.stats.longestSessionDuration)))"),
                StatsItemModel(title: "Current Streak".localized(), value: "\(self.stats.currentStreak)"),
                StatsItemModel(title: "Longest Streak".localized(), value: "\(self.stats.longestStreak)"),
                StatsItemModel(
                    title: "Sessions".localized(),
                    value: self.stats.sessionValue
                ),
            ]
            self.tableView.reloadData()
        }
        
        // so that we don't go back to history again
        meditationService.changeState(.none)
    }
}

extension StatsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models?.count ?? 0
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return StatsItemCell.height
    }
        
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: StatsItemCell.identifier, for: indexPath) as! StatsItemCell
        
        let m = models?[indexPath.row]
        
        cell.configure(title: m?.title, value: m?.value)
        
        return cell
    }
}
