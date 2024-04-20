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
    var moodService: MoodService!
    var premiumHeaderClosed: Bool = false
    
    var sessions: [MeditationSession] = []
    let dateFormatter = DateFormatter()
    
    var didTapOnShare: Bool = false
    
    private var hasPremium: Bool {
        InAppPurchaseManager.shared.hasPurchased(product: .premium)
    }
    
    private var shouldSeePremiumHeader: Bool {
        return !premiumHeaderClosed && !hasPremium && sessions.count >= K.Features.minSessionsBeforeSeePremium
    }
        
    override func viewDidLoad() {
        super.viewDidLoad()
    
        setupTableView()
        
//        #if DEBUG
//        sessionRepository.deleteAll()
//        
//        let startDate = Date.date(day: 1, month: 4, year: 2024)
//        let days = 20
//        
//        let moods = [4,4,3,3,2,2,2,3,3,3,3,2,2,2,2,2,2,2,2,2,2]
//        
//        var meditationSession: MeditationSession?
//        
//        for i in 0...days {
//            meditationSession = MeditationSession(
//                meditationId: "0",
//                name: "Good Morning".localized(),
//                startDate: startDate!.addDays(-i),
//                endDate: Date(),
//                duration: 60 * 10,
//                mood: moods[i % moods.count],
//                notes: [],
//                numPaused: 0,
//                canceled: false,
//                canceledReason: ""
//            )
//            
//            sessionRepository.save(meditationSession: meditationSession)
//        }
//#endif

        
        NotificationCenter.default.addObserver(forName: K.Notifications.inAppPurchasedNotification, object: nil, queue: nil) { notification in
            self.tableView.reloadData()
        }
    
        dateFormatter.dateFormat = "date_time_format_from".localized()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private func setupTableView() {
        tableView.backgroundColor = UIColor.clear
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: HistoryCell.identifier, bundle: nil), forCellReuseIdentifier: HistoryCell.identifier)
        tableView.separatorColor = .none
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
        
        DispatchQueue.main.async {
            self.sessions = self.sessionRepository.loadAllSessions()
            self.tableView.reloadData()
        }
        
        let dialogShown = UserDefaults.standard.bool(forKey: K.UserDefaults.shareMeditationDialogShown)
                
        if (!dialogShown && sessionRepository.hasXSessions(days: K.maxMeditatedBeforeSeeInfo)) {
            let infoVC = ShareAppDialogViewController()
            
            infoVC.show() {
                UserDefaults.standard.setValue(true, forKey: K.UserDefaults.shareMeditationDialogShown)
            }
        }
    
        // so that we don't go back to history again
        meditationService.changeState(.none)
    }
}

extension HistoryViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if shouldSeePremiumHeader && !premiumHeaderClosed {
            let headerView = Bundle.main.loadNibNamed("HistoryPurchaseHeaderView", owner: nil, options: nil)?.first as! HistoryPurchaseHeaderView
            
            headerView.configure(numSessions: min(sessions.count, K.Features.maxHistory), numMaxSessions: sessions.count)
            
            headerView.closeView = {
                self.premiumHeaderClosed = true
                tableView.reloadData()
            }
             
            return headerView
        }
        
        return nil
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForHeaderInSection section: Int) -> CGFloat {
        return shouldSeePremiumHeader ? HistoryPurchaseHeaderView.height : 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return hasPremium ? sessions.count : min(sessions.count, K.Features.maxHistory)
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return HistoryCell.height
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: HistoryCell.identifier, for: indexPath) as! HistoryCell
        
        let session = sessions[indexPath.row]
        
        cell.configure(with: session, mood: moodService.getMoodById(id: session.mood)!, dateFormatter: dateFormatter)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
#if DEBUG
        tableView.deselectRow(at: indexPath, animated: false)
        
        let session = sessions[indexPath.row]
        

        print("""
Meditation: \(session.name)
Duration: \(session.duration)
Num Paused: \(session.numPaused)
Ended Early: \(session.canceled)
Notes: \(NoteRepositoryImpl().countNotes(bySessionId: session.id))
Feeling: \(moodService.getMoodById(id: session.mood)?.emoticon)
""")
        #endif
    }
}
