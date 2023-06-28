//
//  MeditationTableViewEdit.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

final class MeditationTableViewEdit: MeditationTableView {
    var meditationDetailViewController: MeditationDetailViewController
    var meditationCreatorService: MeditationCreatorService
    
    init(meditationDetailViewController: MeditationDetailViewController) {
        self.meditationDetailViewController = meditationDetailViewController
        self.meditationCreatorService = MeditationCreatorService(meditationObject: meditationDetailViewController.meditationObject)
        
        meditationDetailViewController.tableView.register(UINib(nibName: "SectionItemAdd", bundle: nil), forCellReuseIdentifier: "SectionItemAdd")
        meditationDetailViewController.tableView.allowsSelection = true
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return meditationDetailViewController.sectionHeaderMaster()
        } else if section == 1 {
            return meditationDetailViewController.reminderHeader
        } else {
            return meditationDetailViewController.sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0 {
            return meditationDetailViewController.meditationHeader.frame.height
        } else {
            return meditationDetailViewController.reminderHeader?.frame.height ?? 0
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row ==  meditationCreatorService.sections.count {
            meditationDetailViewController.performSegue(withIdentifier: K.Segues.openSectionEdit, sender: meditationDetailViewController)
        }
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 0
        }
        
        return section <= 1 ? 1 : meditationCreatorService.sections.count + 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            
            cell.editButton.isHidden = false
            
            return cell
        } else if indexPath.section == 2 {
            if indexPath.row < meditationCreatorService.sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
                
                if let section = meditationDetailViewController.meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                    cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                    cell.valueLabel.text = section.value
                    
                    if let lastRow = meditationDetailViewController.meditationObject?.sectionObjects.count {
                        if indexPath.row == 0 {
                            cell.applyDesignForFirstCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        } else if indexPath.row == lastRow - 1 {
                            cell.applyDesignForLastCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                        }
                    }
                }
                
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemAdd", for: indexPath) as! SectionItemAdd

                return cell
            }
            
     
        }

        return UITableViewCell()
    }
    
}
