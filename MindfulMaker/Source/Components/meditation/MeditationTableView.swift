//
//  MeditationTableView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

// TODO: REMOVE ME

class MeditationTableView: NSObject, UITableViewDelegate, UITableViewDataSource {
    var meditationDetailViewController: MeditationDetailViewController
    
    init(meditationDetailViewController: MeditationDetailViewController) {
        self.meditationDetailViewController = meditationDetailViewController
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return meditationDetailViewController.masterHeader
        } else if section == 1 {
            return meditationDetailViewController.reminderHeader
        } else if section == 2 {
            return meditationDetailViewController.sectionsHeader
        }
        
        let view = UIView(frame: CGRect(x: 0, y: 0, width: tableView.frame.width, height: 0))
                
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 3 {

            return 0
        }
        
        if section == 0 {
            return meditationDetailViewController.meditationHeader.frame.height
        } else {
            return meditationDetailViewController.reminderHeader?.frame.height ?? 0
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
}
