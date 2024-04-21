//
//  SectionSoundSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit
import SwinjectStoryboard

class SectionSoundSheetViewController: SectionSheetViewController, SectionSoundDelegate {
    @IBOutlet weak var tableView: UITableView!
    
    var service: SoundBowlSoundService!
    var audioService: AudioService!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        audioService = SwinjectStoryboard.defaultContainer.resolve(AudioService.self)!
        
        service?.loadData()

        setupTableView()
    }

    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: SectionSoundCell.identifier, bundle: nil), forCellReuseIdentifier: SectionSoundCell.identifier)
    }
}

//MARK: - UITableViewDelegate
extension SectionSoundSheetViewController: UITableViewDelegate {
    
}

//MARK: - UITableViewDataSource
extension SectionSoundSheetViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return service.data!.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SectionSoundCell.identifier, for: indexPath) as! SectionSoundCell
        
        cell.delegate = self
        
        if let model = service.data?[indexPath.row] {
            cell.configure(with: model)
        }
                
        return cell
    }
    
    func play(sound: Sound?) {
        // Kann man bestimmt besser lösen
        audioService.load(sound: sound)
        audioService.play(sound: sound)
    }
}
