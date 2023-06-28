//
//  MeditationTableViewEdit.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

final class MeditationTableViewEdit: MeditationTableView {
    var meditationCreatorService: MeditationCreatorService
    
    init(meditationDetailViewController: MeditationDetailViewController, meditationCreatorService: MeditationCreatorService) {
        self.meditationCreatorService = meditationCreatorService

        super.init(meditationDetailViewController: meditationDetailViewController)
        
        meditationDetailViewController.tableView.allowsSelection = true
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.section == 3 || indexPath.section == 2 {
            
            if indexPath.row < meditationCreatorService.sections.count {
                meditationDetailViewController.selectedSection = meditationCreatorService.sections[indexPath.row]
            } else {
                meditationDetailViewController.selectedSection = nil
            }
            
            meditationDetailViewController.performSegue(withIdentifier: K.Segues.openSectionEdit, sender: meditationDetailViewController)
        }
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 0
        }
        
        if section <= 1 {
            return 1
        }
        
        if section == 2 {
            return meditationCreatorService.sections.count + 1
        }
        
        return 0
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
                    cell.titleLabel.textColor = UIColor.tintColor
                    cell.valueLabel.textColor = UIColor.tintColor
                    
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
        } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemAdd", for: indexPath) as! SectionItemAdd
                
                return cell
        }
        
        return UITableViewCell()

    }
    
}
