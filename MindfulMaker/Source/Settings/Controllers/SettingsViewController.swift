//
//  SettingsViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit

struct Section {
    let title: String
    let options: [SettingsOption]
}

struct SettingsOption {
    let title: String
    let handler: ((() -> Void))
}

final class SettingsViewController: UIViewController {
    static let storyboardID = "SettingsView"
    
    private let tableView: UITableView = UITableView(frame: .zero, style: .grouped)
    
    var models: [Section] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Settings".localized()
        
        setupTableView()
        configureModel()
    }
        
    private func configureModel() {
        self.models = [
            Section(
                title: "Meditation".localized(),
                options: [
                    SettingsOption(title: "Archived Meditations".localized()) {
                        self.performSegue(withIdentifier: K.Segues.goToArchive, sender: self)
                    }
            ])
        ]
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.register(UINib(nibName: SettingsCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.frame = view.bounds
    }
}


//MARK: - TableViewDelegate
extension SettingsViewController: UITableViewDelegate {
    
}

//MARK: - TableViewDataSource
extension SettingsViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return models.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models[section].options.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return models[section].title
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SettingsCell.identifier, for: indexPath) as! SettingsCell
        let model = models[indexPath.section].options[indexPath.row]
        
        cell.configure(with: model)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        let model = models[indexPath.section].options[indexPath.row]
        model.handler()
    }
}
