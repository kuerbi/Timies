//
//  SettingsViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit
import BottomSheet
import StoreKit

enum SettingsOptionType {
    case valueCell(model: SettingsValueOption)
    case switchCell(model: SettingsSwitchOption)
    case linkCell(model: SettingsLinkOption)
}

struct Section {
    let title: String
    let options: [SettingsOptionType]
}

struct SettingsOption {
    let title: String
    let handler: ((() -> Void))
}

final class SettingsViewController: MasterViewController {
    static let storyboardID = "SettingsView"
    
    var settingsService = SettingsService()
    
    private let tableView: UITableView = UITableView(frame: .zero, style: .insetGrouped)
        
    var models: [Section] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Settings".localized()
        
        setupTableView()
        configureModel()
    }
        
    private func configureModel() {
        let langValue = Locale.current.localizedString(forIdentifier: settingsService.language!.identifier)
        
        self.models = [
            Section(
                title: "App",
                options: [
                    .valueCell(
                        model: SettingsValueOption(
                            title: "Language",
                            value: langValue,
                            handler: languageHandler
                        )
                    ),
                    .valueCell(
                        model: SettingsValueOption(
                            title: "Interface Style",
                            value: settingsService.interfaceStyle.stringValue(),
                            handler: interfaceHandler)
                    ),
//                    .switchCell(
//                        model: SettingsSwitchOption(
//                            title: "Notifications",
//                            isOn: settingsService.notificationOn,
//                            handler: notificationHandler)
//                    )
            ]),
            Section(
                title: "Meditation",
                options: [
                    .linkCell(model: SettingsLinkOption(title: "Archived Meditations".localized()) {
                        self.performSegue(withIdentifier: K.Segues.goToArchive, sender: self)
                    }),
//                    .linkCell(model: SettingsLinkOption(title: "How To Meditate") {
//                        self.performSegue(withIdentifier: K.Segues.goToArchive, sender: self)
//                    })
                ]
            ),
            Section(
                title: "Feedback".localized(),
                options: [
                    .linkCell(model: SettingsLinkOption(title: "Rate the App".localized()) {
                        // Rate the App
                        if let url = URL(string: "itms-apps://itunes.apple.com/app/id\(K.appID)?action=write-review") {
                              UIApplication.shared.open(url)
                          }
                    }),
                    .linkCell(model: SettingsLinkOption(title: "Share the App".localized()) {
                        // Share the App
                        let textToShare = "Check out this great meditation app\n\nhttps://apps.apple.com/app/id\(K.appID)".localized()
                        let activityViewController = UIActivityViewController(activityItems: [textToShare], applicationActivities: nil)
                        
                        self.present(activityViewController, animated: true, completion: nil)
                    }),
                    .linkCell(model: SettingsLinkOption(title: "Donate".localized()) {
                        // Donate 
                        if let url = URL(string: "https://www.paypal.com/paypalme/herzglaube") {
                            UIApplication.shared.open(url)
                        }
                    }),
                ]
            ),
            Section(title: "Info".localized(), options: [
                .linkCell(model: SettingsLinkOption(title: "Author".localized()) {
                    self.performSegue(withIdentifier: K.Segues.goToAuthor, sender: self)
                }),
                .linkCell(model: SettingsLinkOption(title: "Licenses".localized()) {
                    self.performSegue(withIdentifier: K.Segues.goToLicenses, sender: self)
                }),
            ])
        ]
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.register(UINib(nibName: SettingsLinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsLinkViewCell.identifier)
        tableView.register(UINib(nibName: SettingsValueViewCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsValueViewCell.identifier)
        tableView.register(UINib(nibName: SettingsSwitchViewCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsSwitchViewCell.identifier)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.frame = view.bounds
    }
    
    private func languageHandler() {
        let vc = LanguageViewController()
        
        vc.settingsService = settingsService
        
        vc.didChangeLocale = { [self] language in
            settingsService.language = language
            
            configureModel()
        }
        
        tabBarController?.presentBottomSheet(viewController: vc, configuration: .default)
    }
    
    private func interfaceHandler() {
        let vc = InterfaceStyleViewController()
        
        vc.settingsService = settingsService
                
        vc.didChangeInterfaceStyle = { [self] appeareance in
            settingsService.interfaceStyle = appeareance
            configureModel()
            
            tableView.reloadRows(at: [IndexPath(row: 1, section: 0)], with: .none)
        }
        
        tabBarController?.presentBottomSheet(viewController: vc, configuration: .default)
    }
    
    private func notificationHandler(_ isOn: Bool) {
        settingsService.notificationOn = isOn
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
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 52.0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models[section].options.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return models[section].title.localized()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let model = models[indexPath.section].options[indexPath.row]
        
        switch model.self {
            case .valueCell(model: let model):
                let cell = tableView.dequeueReusableCell(withIdentifier: SettingsValueViewCell.identifier, for: indexPath) as! SettingsValueViewCell
                
                cell.configure(with: model)
            
                return cell
                
            case .switchCell(model: let model):
                let cell = tableView.dequeueReusableCell(withIdentifier: SettingsSwitchViewCell.identifier, for: indexPath) as! SettingsSwitchViewCell
                
                cell.configure(with: model)
                
                return cell
            case .linkCell(model: let model):
                let cell = tableView.dequeueReusableCell(withIdentifier: SettingsLinkViewCell.identifier, for: indexPath) as! SettingsLinkViewCell
                
                cell.configure(with: model)
                
                return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: false)
        
        let model = models[indexPath.section].options[indexPath.row]
            
        switch model.self {
            case .valueCell(model: let model):
                _ = model.handler()
            case .switchCell(model: let model):
                _ = model.handler(model.isOn)
            case .linkCell(model: let model):
                _ = model.handler()
        }
    }
}
