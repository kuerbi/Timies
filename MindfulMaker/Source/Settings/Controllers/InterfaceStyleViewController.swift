//
//  InterfaceDesignViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 22.12.23.
//

import UIKit

struct AppeareanceModel {
    let title: String
    let interfaceStyle: UIUserInterfaceStyle
}

class InterfaceStyleViewController: MasterViewController, UITableViewDelegate, UITableViewDataSource {
    var settingsService: SettingsService?
    
    var models: [AppeareanceModel] = [
        AppeareanceModel(title: "System", interfaceStyle: .unspecified),
        AppeareanceModel(title: "Dark", interfaceStyle: .dark),
        AppeareanceModel(title: "Light", interfaceStyle: .light),
    ]
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.separatorStyle = .none
        tableView.bounces = false
        
        return tableView
    }()
    
    var didChangeInterfaceStyle: ((_ interfaceStyle: UIUserInterfaceStyle) -> Void)?
        
    override func viewDidLoad() {
        super.viewDidLoad()

        preferredContentSize.height = 156 + 32
        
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
            
        switch settingsService?.interfaceStyle {
            case .unspecified:
                tableView.selectRow(at: IndexPath(row: 0, section: 0), animated: false, scrollPosition: .none)
            case .light:
                tableView.selectRow(at: IndexPath(row: 1, section: 0), animated: false, scrollPosition: .none)
            case .dark:
                tableView.selectRow(at: IndexPath(row: 2, section: 0), animated: false, scrollPosition: .none)
            case .none:
                tableView.selectRow(at: IndexPath(row: 0, section: 0), animated: false, scrollPosition: .none)
            @unknown default:
                tableView.selectRow(at: IndexPath(row: 0, section: 0), animated: false, scrollPosition: .none)
        }
        
        tableView.selectRow(at: IndexPath(row: 2, section: 1), animated: false, scrollPosition: .none)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let model = models[indexPath.row]
        
        cell.accessoryType = model.interfaceStyle == settingsService?.interfaceStyle ? .checkmark : .none
        
        if #available(iOS 14.0, *) {
            var content = cell.defaultContentConfiguration()
            content.text = model.title.localized()
            cell.contentConfiguration = content
        } else {
            cell.textLabel?.textColor = K.Colors.myWhite
            cell.textLabel?.text = model.title.localized()
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Interface Style".localized()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = models[indexPath.row]
        
        didChangeInterfaceStyle?(model.interfaceStyle)
        
        dismiss(animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        models.count
    }
}




