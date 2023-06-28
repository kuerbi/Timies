//
//  MeditationTableViewEdit.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

final class MeditationTableViewEdit: MeditationTableView  {
    var meditationCreatorService: MeditationCreatorService
    
    init(meditationDetailViewController: MeditationDetailViewController, meditationCreatorService: MeditationCreatorService) {
        self.meditationCreatorService = meditationCreatorService

        super.init(meditationDetailViewController: meditationDetailViewController)
        
        meditationDetailViewController.tableView.allowsSelection = true
        meditationDetailViewController.tableView.dragInteractionEnabled = true
        meditationDetailViewController.tableView.setEditing(true, animated: true)
        meditationDetailViewController.tableView.reloadData()
    }
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == 2
    }
    
    func tableView(_ tableView: UITableView, editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        return .none
    }
    
    func tableView(_ tableView: UITableView, shouldIndentWhileEditingRowAt indexPath: IndexPath) -> Bool {
        return false
    }
    
    func tableView(_ tableView: UITableView, moveRowAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        guard destinationIndexPath.section != 2 && destinationIndexPath.row != 0 else {
            // Prevent moving other rows to the position of the first row
            return
        }
        
        if sourceIndexPath.section == 2 && destinationIndexPath.section == 2 {
            let cellToMove = meditationCreatorService.sections[sourceIndexPath.row]
            meditationCreatorService.sections.remove(at: sourceIndexPath.row)
            meditationCreatorService.sections.insert(cellToMove, at: destinationIndexPath.row)
        
        }
    }
    
    func tableView(_ tableView: UITableView, targetIndexPathForMoveFromRowAt sourceIndexPath: IndexPath, toProposedIndexPath proposedDestinationIndexPath: IndexPath) -> IndexPath {
    
        if proposedDestinationIndexPath.row == 0 || proposedDestinationIndexPath.section != 2 {
            return sourceIndexPath
        }
        
        // Allow moving to the proposed destination index path for other rows
        return proposedDestinationIndexPath
    }
    
    func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        return indexPath.section == 2 && indexPath.row != 0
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
            return meditationCreatorService.sections.count
        }
        
        return 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            
            cell.editButton.isHidden = false
            
            return cell
        } else if indexPath.section == 2 {
            if indexPath.row < meditationCreatorService.sections.count {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
                
                cell.cleanDesign()
                
                if let section = meditationDetailViewController.meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                    cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.description
                    cell.valueLabel.text = section.value
                }
                
                if let lastRow = meditationDetailViewController.meditationObject?.sectionObjects.count {
                    if indexPath.row == 0 {
                        cell.applyDesignForFirstCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                    } else if indexPath.row == lastRow - 1 {
                        cell.applyDesignForLastCell(cellSize: CGSize(width: tableView.frame.width, height: 48))
                    }
                }
                
                return cell
            }
        } else if indexPath.section == 3 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemAdd", for: indexPath) as! SectionItemAdd
                
                return cell
        }
                
        return UITableViewCell(frame: CGRect.zero)

    }
    
}
