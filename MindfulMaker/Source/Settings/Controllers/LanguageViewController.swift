//
//  LanguageViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 22.12.23.
//

import UIKit

class LanguageViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var settingsService: SettingsService?

    var models: [Locale] = [
        Locale(identifier: "en"),
        Locale(identifier: "de")
    ]
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.separatorStyle = .none
        
        return tableView
    }()
    
    var didChangeLocale: ((_ locale: Locale) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        preferredContentSize.height = 52 * 2 + 32
        
        view.backgroundColor = K.Colors.myWhite
    
        view.addSubview(tableView)
                
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        
        tableView.delegate = self
        tableView.dataSource = self

    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Language".localized()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let model = models[indexPath.row]
        
        cell.accessoryType = model.identifier == settingsService?.language?.identifier ? .checkmark : .none
    
        if #available(iOS 14.0, *) {
            var content = cell.defaultContentConfiguration()
            content.text = Locale.current.localizedString(forIdentifier: model.identifier)
            cell.contentConfiguration = content
        } else {
            cell.textLabel?.textColor = K.Colors.myWhite
            cell.textLabel?.text = Locale.current.localizedString(forIdentifier: model.identifier)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = models[indexPath.row]
        
        dismiss(animated: true) {
            self.didChangeLocale?(model)
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        models.count
    }
}

