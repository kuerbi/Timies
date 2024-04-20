//
//  SectionSoundSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit

class SectionSoundSheetViewController: SectionSheetViewController {
    @IBOutlet weak var tableView: UITableView!
    
    var service: SectionSoundService!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 300
        
        service.loadData()

        // Do any additional setup after loading the view.
        setupTableView()
    }

    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: SectionItemPreviewCell.identifier, bundle: nil), forCellReuseIdentifier: SectionItemPreviewCell.identifier)
    }
}

//MARK: - UITableViewDelegate
extension SectionSheetViewController: UITableViewDelegate {
    
}

//MARK: - UITableViewDataSource
extension SectionSheetViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SectionItemPreviewCell.identifier, for: indexPath) as! SectionItemPreviewCell
        
       // let section = MeditationSection.sound(ressource: <#T##String#>, source: <#T##Source#>)
        
        cell.configure(with: service.a)
        
        return cell
    }
}
