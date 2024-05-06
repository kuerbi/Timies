//
//  NoteViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.04.24.
//

import UIKit
import IQKeyboardManagerSwift

class NoteViewController: UIViewController {
    typealias CompletionNote = (() -> Void)?
    
    var segueIdentifier: String?
    
    lazy var tableView: UITableView = {
        let tableView: UITableView = UITableView()
        
        tableView.frame = view.bounds
        tableView.register(UINib(nibName: NoteCell.identifier, bundle: nil), forCellReuseIdentifier: NoteCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.estimatedRowHeight = NoteCell.height
        tableView.bounces = false
        
        // TODO: Man sollte bei der statistik auch die Uhrzeit sehen
        // Beispiel: Heute, um 09:00
        
        // No Seperator
        tableView.separatorStyle = .none
        tableView.separatorColor = .clear
        tableView.separatorInset = .zero
        tableView.separatorEffect = .none
        tableView.backgroundColor = K.Colors.note
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        
        return tableView
    }()
        
    var completion: CompletionNote!
        
    var editingIndexPath: IndexPath?
    
    var toolbarAction: NoteCellAction?

    var noteService: NoteService!
    var meditationService: MeditationService! // <- Need this for the MeditationSession
        
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        
        tableView.frame = view.bounds
    }
    
    /// scroll to the last row
    private func scrollDownTableView() {
        let lastSection = tableView.numberOfSections - 1
        let lastRow = tableView.numberOfRows(inSection: lastSection) - 1
        let indexPath = IndexPath(row: lastRow, section: lastSection)

        // Scroll to the last row
        tableView.scrollToRow(at: indexPath, at: .bottom, animated: false)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Setup NoteService
        noteService.session = meditationService.meditationSession
        noteService.meditation = meditationService.meditation
                
        // Setup TableView
        view.addSubview(tableView)
        view.backgroundColor = K.Colors.note

        setupSheetPresentationController()
        
        IQKeyboardManager.shared.enableAutoToolbar = false
    }
    
    // Funktion zur Berechnung der Höhe der letzten Zelle
    func calculateLastCellHeight() -> CGFloat {
        let totalHeight = tableView.bounds.size.height
        let contentHeight = tableView.contentSize.height
        let remainingHeight = totalHeight - contentHeight
        
        return max(remainingHeight, 0)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        loadNotes()
    }
    
    func loadNotes() {
        noteService.notes = []
        
        if let session = meditationService.meditationSession {
            noteService.loadNotes(byMeditationId: session.meditationId)
        }
        
        // Add new Note
        noteService.notes.append(Note.newNote())
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
        // scrollDownTableView()
    }
        
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if let completion = completion {
            completion?()
        }
    }
 
    func showSheet(animated: Bool, completion: @escaping () -> Void) {
        self.completion = completion
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    
    private func setupSheetPresentationController() {
        sheetPresentationController?.detents = [.large()]
        sheetPresentationController?.selectedDetentIdentifier = .large
        sheetPresentationController?.presentingViewController.isModalInPresentation = false
    }
}


//MARK: - UITableViewDelegate
extension NoteViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row < noteService.notes.count - 1 {
            return noteService.notes[indexPath.row].calcHeight()
        } else if indexPath.row == noteService.notes.count - 1 {
            return calculateLastCellHeight()
        }
        
        return Note.newNote().calcHeight()
    }
}

//MARK: - UITableViewDataSource
extension NoteViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return noteService.notes.count
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        editingIndexPath = indexPath
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: NoteCell.identifier, for: indexPath) as! NoteCell
        
        cell.configure(with: noteService.notes[indexPath.row])
      
        /// Zeige keyboard wenn es nicht die embed view ist
        if segueIdentifier != K.Segues.embedNote {
            if indexPath.row == noteService.notes.count - 1 {
                cell.textView.becomeFirstResponder()
            }
            
        }
     
        // Update Note
        cell.noteChanged = { note, number in
            self.noteService.notes[number] = note
        }
        
        cell.toolbarTapped = { action in
            self.toolbarAction = action
            self.dismiss(animated: true)
            
            cell.textView.resignFirstResponder()
            
            switch action {
                case .done:
                    self.noteService.updateAllNotes()
                case .cancel:
                    self.loadNotes()
            }

        }
        
        return cell
    }
}
