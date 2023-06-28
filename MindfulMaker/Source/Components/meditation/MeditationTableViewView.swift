//
//  MeditationTableViewView.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

final class MeditationTableViewView: MeditationTableView {
    override init(meditationDetailViewController: MeditationDetailViewController) {
        super.init(meditationDetailViewController: meditationDetailViewController)

        meditationDetailViewController.tableView.allowsSelection = false
        meditationDetailViewController.tableView.dragInteractionEnabled = false
        meditationDetailViewController.tableView.dragDelegate = nil
        meditationDetailViewController.tableView.dropDelegate = nil
        meditationDetailViewController.tableView.setEditing(false, animated: true)
        meditationDetailViewController.tableView.layoutIfNeeded()
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 0
        }
        
        return section <= 1 ? 1 : meditationDetailViewController.meditationObject?.sectionObjects.count ?? 0
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            
            cell.editButton.isHidden = !meditationDetailViewController.isEditing
            
            return cell
        } else if indexPath.section == 2 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
            
            if let section = meditationDetailViewController.meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                cell.valueLabel.text = section.value
                cell.titleLabel.textColor = UIColor(named: "MyBlack")
                cell.valueLabel.textColor = UIColor(named: "MyBlack")
                
                cell.cleanDesign()
                
                if let lastRow = meditationDetailViewController.meditationObject?.sectionObjects.count {
                    if indexPath.row == 0 {
                        cell.applyDesignForFirstCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                    } else if indexPath.row == lastRow - 1 {
                        cell.applyDesignForLastCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                    }
                }
            }
            
            return cell
        }

        return UITableViewCell()
    }
    
}
