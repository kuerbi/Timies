//
//  SectionSoundSheetViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 20.04.24.
//

import UIKit
import SwinjectStoryboard
import AVFAudio

class SectionSoundSheetViewController: SectionSheetViewController, SectionSoundDelegate {
    @IBOutlet weak var tableView: UITableView!
    
    var service: (any DataService)!
    var audioService: AudioService!
    var selectedSound: Sound?
    var lastPlayedSound: Sound?
    var currentPlayer: AVAudioPlayer?
    var currentPlayingCell: SectionSoundCell?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        preferredContentSize.height = 360
                
        audioService = SwinjectStoryboard.defaultContainer.resolve(AudioService.self)!
        
        service?.load()

        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        var row: Int? = 0
        
        if service is SoundBowlSoundService {
            row = (service as? SoundBowlSoundService)?.data?.firstIndex(where: { $0.displayName == section?.path })
        } else if service is MusicSoundService {
            row = (service as? MusicSoundService)?.data?.firstIndex(where: { $0.displayName == section?.path })
        }
        
        let indexPath: IndexPath = IndexPath(row: row ?? 0, section: 0)
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .bottom)
        selectSound(service.data?[indexPath.row] as? Sound)
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        audioService.stopAll()
    }
    
    
    @IBAction func saveSoundTapped(_ sender: UIButton) {
        completion?(section, sectionPosition)
        dismiss(animated: true)
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: SectionSoundCell.identifier, bundle: nil), forCellReuseIdentifier: SectionSoundCell.identifier)
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
    }
    
    private func selectSound(_ sound: Sound?) {
        guard let selectedSound = sound else { return }
        
        let source: Source = selectedSound.isLocal ? Source.local : Source.server
                
        if service is SoundBowlSoundService {
            section = MeditationSection.sound(path: selectedSound.displayName, source: source)
            return
        }
        
        if service is MusicSoundService {
            section = MeditationSection.music(path: selectedSound.displayName, source: source)
        }
    }
    
    func play(sound: Sound?, cell: SectionSoundCell, lastCell: SectionSoundCell?)  {
        guard let sound = sound else { return  }
        
        currentPlayingCell = cell
        
        audioService.stop(sound: lastPlayedSound)
        lastCell?.isSoundPlaying = false
        
        audioService.stop(sound: sound)
        audioService.load(sound: sound)
        audioService.play(sound: sound)
        currentPlayingCell?.isSoundPlaying = true
        currentPlayer = audioService.getPlayerFor(sound: sound)
        currentPlayer?.delegate = self
        
        lastPlayedSound = sound
    }
    

    func stop(sound: Sound?, cell: SectionSoundCell, lastCell: SectionSoundCell?) {
        audioService.stop(sound: sound)
        lastCell?.isSoundPlaying = false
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
            cell.configure(with: model as! Sound)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectSound(service.data?[indexPath.row] as? Sound)
    }
}

//MARK: - AudioPlayerDelegate
extension SectionSoundSheetViewController: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        currentPlayingCell?.isSoundPlaying = false
    }
}
