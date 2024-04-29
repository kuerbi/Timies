//
//  SettingsViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 05.07.23.
//

import UIKit
import BottomSheet
import StoreKit
import MessageUI

enum SettingsOptionType {
    case premiumCell
    case valueCell(model: SettingsValueOption)
    case switchCell(model: SettingsSwitchOption)
    case linkCell(model: LinkCellModel)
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
    
    var prepareMeditationService = PrepareMeditationService()
    
    private let tableView: UITableView = UITableView(frame: .zero, style: .insetGrouped)
    
    var models: [Section] = []
    
    var hasPremium: Bool = false
    
    var observer: Any?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Settings".localized()
        
        setupTableView()
        configureModel()
        
        hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
        
        observer = NotificationCenter.default.addObserver(forName: K.Notifications.inAppPurchasedNotification, object: nil, queue: nil) { notification in
            self.hasPremium = InAppPurchaseManager.shared.hasPurchased(product: .premium)
            self.tableView.reloadData()
        }
    }
    
    deinit {
        if let observer = observer {
            NotificationCenter.default.removeObserver(observer)
        }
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
                  
                    .switchCell(model: SettingsSwitchOption(title: "auto_preloading".localized(), isOn: settingsService.preloading, handler: { on in
                        self.settingsService.preloading = on
                    })),
                    .linkCell(model: LinkCellModel(title: "restore_purchase".localized(), handler: {
                        InAppPurchaseManager.shared.restorePurchases()
                    }))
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
                    .linkCell(model: LinkCellModel(title: "Archived Meditations".localized()) {
                        self.performSegue(withIdentifier: K.Segues.goToArchive, sender: self)
                    }),
                    .valueCell(model: SettingsValueOption(title: "Preparation Time".localized(), value: Utils.toMinuteOrSecondsString(prepareMeditationService.duration), handler: changePrepareDurationHandler)),
                    .switchCell(model: SettingsSwitchOption(title: "Begins Dark".localized(), isOn: settingsService.beginsDark, handler: { bool in
                        self.settingsService.beginsDark = bool
                    }))
//                    .linkCell(model: SettingsLinkOption(title: "How To Meditate") {
//                        self.performSegue(withIdentifier: K.Segues.goToArchive, sender: self)
//                    })
                ]
            ),
            Section(
                title: "Feedback".localized(),
                options: [
                    .linkCell(model: LinkCellModel(title: "Rate App".localized()) {
                        // Rate the App
                        if let url = URL(string: "itms-apps://itunes.apple.com/app/id\(K.appID)?action=write-review") {
                              UIApplication.shared.open(url)
                          }
                    }),
                    .linkCell(model: LinkCellModel(title: "Share App".localized()) {
                        // Share App
                        let textToShare = String(format: "share_text_in_settings".localized(), K.appID)
                        let items: [Any] = [textToShare, URL(string: K.shareAppLink)!]

                        let activityViewController = UIActivityViewController(activityItems: items, applicationActivities: nil)
                        
                        activityViewController.popoverPresentationController?.sourceView = self.view
                        activityViewController.popoverPresentationController?.sourceRect = .zero
                        
                        self.present(activityViewController, animated: true)
                    }),
                    .linkCell(model: LinkCellModel(title: "Submit Idea".localized(), handler: featureSuggestiontHandler)),
                    .linkCell(model: LinkCellModel(title: "Bug Found".localized(), handler: bugSuggestiontHandler))
                ]
            ),
            Section(title: "Info".localized(), options: [
                .linkCell(model: LinkCellModel(title: "Author".localized()) {
                    let vc = AuthorViewController()
                                        
                    vc.configure(
                        title: "author_title".localized(),
                        body: "author_body".localized()
                    )
                    
                    vc.show()
                }),
                .linkCell(model: LinkCellModel(title: "Licenses".localized()) {
                    self.performSegue(withIdentifier: K.Segues.goToLicenses, sender: self)
                }),
            ]),
            Section(
                title: "", options: [
                    .premiumCell
                ]
            )
        ]
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.register(UINib(nibName: BuyPremiumCell.identifier, bundle: nil), forCellReuseIdentifier: BuyPremiumCell.identifier)
        tableView.register(UINib(nibName: SettingsValueViewCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsValueViewCell.identifier)
        tableView.register(UINib(nibName: SettingsSwitchViewCell.identifier, bundle: nil), forCellReuseIdentifier: SettingsSwitchViewCell.identifier)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
    
    private func featureSuggestiontHandler() {
        if MFMailComposeViewController.canSendMail() {
            let mailComposer = MFMailComposeViewController()
        
            mailComposer.mailComposeDelegate = self
            mailComposer.setToRecipients(["feature@baumapps.com"])
            mailComposer.setSubject(String(format: "idea_subject".localized(), K.appName))
        
            present(mailComposer, animated: true, completion: nil)
        } else {
            let alert = UIAlertController(title: "feature_send_not_possible_title".localized(), message: "feature_send_not_possible_body".localized(), preferredStyle: .alert)

            alert.addAction(UIAlertAction(title: "OK".localized(), style: .default, handler: { _ in
                alert.dismiss(animated: true)
            }))
            
            present(alert, animated: true)
        }
    }
    
    private func bugSuggestiontHandler() {
        if MFMailComposeViewController.canSendMail() {
                let mailComposer = MFMailComposeViewController()
    
                mailComposer.mailComposeDelegate = self
                mailComposer.setToRecipients(["bugs@baumapps.com"])
                mailComposer.setSubject(String(format: "bug_subject".localized(), K.appName))
            
                present(mailComposer, animated: true, completion: nil)
        } else {
            let alert = UIAlertController(title:  "bug_send_not_possible_title".localized(), message: "bug_send_not_possible_body".localized(), preferredStyle: .alert)

            alert.addAction(UIAlertAction(title: "OK".localized(), style: .default, handler: { _ in
                alert.dismiss(animated: true)
            }))
            
            present(alert, animated: true)
        }
    }
    
    private func changePrepareDurationHandler() {
        let vc = PrepareDurationViewController()
        
        
        self.tabBarController?.presentBottomSheetInsideNavigationController(viewController: vc, configuration: .default, dismissCompletion: {
            self.prepareMeditationService.duration = Int(vc.slider.value)
            self.configureModel()
            self.tableView.reloadRows(at: [IndexPath(row: 1, section: 1)], with: .none)
        })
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
            
            self.overrideUserInterfaceStyle = appeareance
                        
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
        return indexPath.section != models.count - 1 ? 52 : (hasPremium ? 0 : BuyPremiumCell.height)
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
                let cell = tableView.dequeueReusableCell(withIdentifier: LinkViewCell.identifier, for: indexPath) as! LinkViewCell
                
                cell.configure(with: model)
                
                return cell
            
            case .premiumCell:
                let cell = tableView.dequeueReusableCell(withIdentifier: BuyPremiumCell.identifier, for: indexPath) as! BuyPremiumCell
                    cell.didTouchPremiumButton = {
                        InAppPurchaseManager.shared.purchase(product: .premium) { success in
                            if (!success) {
                                let alert = UIAlertController(title: "Error", message: "The product with the productIdentifier \(Product.premium.rawValue) cannot be found in storekit. Got the In-App purchase rejected?", preferredStyle: .alert)
                                
                                alert.addAction(UIAlertAction(title: "OK".localized(), style: .default, handler: { _ in
                                    alert.dismiss(animated: true)
                                }))
                                
                                self.present(alert, animated: true)
                            }
                        }
                    }
                    cell.isHidden = hasPremium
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
            default:
                break
        }
    }
}


//MARK: - MailComposer
extension SettingsViewController: MFMailComposeViewControllerDelegate {
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
         controller.dismiss(animated: true, completion: nil)
     }
}
