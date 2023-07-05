//
//  ArchivedMeditationsViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit

// TODO: Maybe we can share the code of the tableview with ArchivedMeditationsViewController and MeditationOverviewController
final class ArchivedMeditationsViewController: UIViewController {
    static let storyboardID = "ArchivedMeditationView"
    
    var meditations: [Meditation] = []
    var repository: MeditationRepository!

    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        meditations = repository.getMeditations(isArchived: true)
        tableView.reloadData()
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: MeditationCell.identifier, bundle: nil), forCellReuseIdentifier: MeditationCell.identifier)
        tableView.backgroundColor = UIColor.clear
        tableView.contentInset.bottom = 16
    }
}

//MARK: - TableView
extension ArchivedMeditationsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditations.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MeditationCell.identifier, for: indexPath) as! MeditationCell
        let meditation = meditations[indexPath.row]
        
        
        cell.setMeditation(meditation)
        cell.isArchivItem = true
        
        cell.deleteButtonWasPressed = {
            let dialog = SeshAlertViewController()
            dialog.show()
            dialog.titleText = "Meditation Löschen"
            dialog.bodyText = "Möchtest du diese Meditation endgültig löschen? Du kannst das nicht rückgängig machen"
            dialog.yesPressed = {
                self.repository.delete(meditation: meditation)
                self.meditations = self.repository.getMeditations(isArchived: true)
                tableView.reloadData()
            }
        }
        
        cell.unarchiveButtonWasPressed = {
            self.repository.archive(meditation: meditation, false)
            // TODO: Kann man bestimmt noch besser machen. Indem man nicht nochmal eine Datenbankabfrage macht
            self.meditations = self.repository.getMeditations(isArchived: true)
            tableView.reloadData()
        }
        
        return cell
    }
}


