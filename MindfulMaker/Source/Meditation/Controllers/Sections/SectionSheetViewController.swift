//
//  SectionSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSheetViewController: UIViewController {
    static let cellHeight = 52.0
    
    @IBOutlet weak var tableView: UITableView!
    
    lazy var models: [LinkCellModel] = {
        let models: [LinkCellModel] = [
            LinkCellModel(title: "Starte Timer", handler: handleTimerTapped),
            LinkCellModel(title: "Play Sound", handler: handleSoundTapped),
            LinkCellModel(title: "Play Music", handler: handleMusicTapped)
        ]
        
        return models
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: K.Colors.myBlack]

        title = "What should happen next?".localized()
    
        preferredContentSize.height = 52 * 3
        
        setupTableView()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // No Animation
        CATransaction.setDisableActions(true)
    }
 
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        CATransaction.setDisableActions(true)

    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: LinkViewCell.identifier, bundle: nil), forCellReuseIdentifier: LinkViewCell.identifier)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func handleTimerTapped() {
        print("Timer Tapped")
                
        let timerSheetVC = SectionTimerSheetViewController()
        navigationController?.pushViewController(timerSheetVC, animated: false)
    }
    
    private func handleSoundTapped() {
        print("Sound Tapped")

    }
    
    private func handleMusicTapped() {
        print("Music Tapped")

    }
}

//MARK: - TableViewDelegate
extension SectionSheetViewController:  UITableViewDelegate {
    
}

//MARK: - TableViewDataSource
extension SectionSheetViewController:  UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return models.count
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return Self.cellHeight
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: LinkViewCell.identifier, for: indexPath) as! LinkViewCell
        
        cell.configure(with: models[indexPath.row])
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        models[indexPath.row].handler()
    }
}

