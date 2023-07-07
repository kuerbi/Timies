//
//  ReasonsAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import UIKit
import Combine
import SwinjectStoryboard

class ReasonsWithSelectable {
    let title: String
    let description: String
    var isSelected: Bool
    
    init(title: String, description: String, isSelected: Bool) {
        self.title = title
        self.description = description
        self.isSelected = isSelected
    }
}

final class ReasonsBoxViewController: UIViewController {
    let container = SwinjectStoryboard.defaultContainer
    
    static let identifier = "ReasonsBoxViewController"
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var okayButton: UIButton!
    
    var tableView: UITableView!
    var completion: ((_ reason: MeditationReason?) -> Void)?
    
    var lastSelectedIndexPath: IndexPath?
    
    var reasonsWithSelectable: [ReasonsWithSelectable]
    
    var reasons: [MeditationReason]
    
    var selectedReason: MeditationReason?
    
    init() {
        let repository = container.resolve(MeditationReasonRepository.self)!
        reasons = repository.getReasons()
        
        reasonsWithSelectable = reasons.map({ reason in
            ReasonsWithSelectable(
                title: reason.title,
                description: reason.description,
                isSelected: false
            )
        })
        
        super.init(nibName: ReasonsBoxViewController.identifier, bundle: Bundle(for: ReasonsBoxViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupContentView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        setupTableView()
    }
    
    func setupTableView() {
        tableView = UITableView(frame: containerView.bounds)
        containerView.addSubview(tableView)

        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UINib(nibName: ReasonCell.identifier, bundle: nil), forCellReuseIdentifier: ReasonCell.identifier)
        tableView.separatorStyle = .none
        tableView.allowsSelection = true
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        tableView.bounces = false
        tableView.backgroundColor = UIColor.clear
    }
    
    func setupContentView() {
        contentView.layer.cornerRadius = 16
    }
    
    func show(animated: Bool, completion: @escaping (_ reason: MeditationReason?) -> Void) {
        self.completion = completion
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    
    @IBAction func okayButtonPressed(_ sender: UIButton) {
        completion!(selectedReason)
        dismiss(animated: true)
    }
}

extension ReasonsBoxViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return reasons.count
    }
    
    func tableView(_ tableView: UITableView, willSelectRowAt indexPath: IndexPath) -> IndexPath? {
        selectedReason = reasons[indexPath.row]
        
        return indexPath
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.beginUpdates()
        
        if let lastSelectedIndexPath = lastSelectedIndexPath {
            if indexPath == lastSelectedIndexPath {
                let reasonWithSelectable = reasonsWithSelectable[indexPath.row]
                reasonWithSelectable.isSelected = !reasonWithSelectable.isSelected
                
                if reasonWithSelectable.isSelected {
                    tableView.deselectRow(at: indexPath, animated: true)
                    selectedReason = nil
                }
            }
        }
        
        lastSelectedIndexPath = indexPath
        tableView.endUpdates()
        tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ReasonCell.identifier, for: indexPath) as! ReasonCell
  
        cell.configure(with: reasonsWithSelectable[indexPath.row])

        return cell
    }
    
    
}
