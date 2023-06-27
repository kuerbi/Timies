//
//  ReasonsAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import UIKit
import Combine

class ReasonsBoxViewController: UIViewController {
    @IBOutlet weak var placeholderView: UIView!
    @IBOutlet weak var viewForPlaceholder: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var okayButton: UIButton!
    
    var tableView: UITableView?
    var createOrEditMeditation: CreateOrEditMeditation?
    var selectedReason: MeditationReason?
        
    init() {
        super.init(nibName: "ReasonsBoxViewController", bundle: Bundle(for: ReasonsBoxViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        placeholderView.backgroundColor = .clear
        
        setupTableView()
        setupContainerView()
    }
    
    func setupTableView() {
        tableView = UITableView(frame: placeholderView.frame)
        
        placeholderView.removeFromSuperview()
        viewForPlaceholder.insertSubview(tableView!, at: 0)

        tableView?.dataSource = self
        tableView?.delegate = self
        tableView?.register(UINib(nibName: "ReasonCell", bundle: nil), forCellReuseIdentifier: "ReasonCell")
        tableView?.separatorStyle = .none
        tableView?.allowsSelection = true
        tableView?.showsVerticalScrollIndicator = false
        tableView?.showsHorizontalScrollIndicator = false
        tableView?.bounces = false
        tableView?.backgroundColor = UIColor.clear
    }
    
    func setupContainerView() {
        containerView.layer.cornerRadius = 16
    }
    
    func show(createOrEditMeditation: CreateOrEditMeditation) {
        self.createOrEditMeditation = createOrEditMeditation
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
           view.alpha = 0.5
        }
    }
    
    @IBAction func okayButtonPressed(_ sender: UIButton) {
        dismiss(animated: true) {
            self.createOrEditMeditation?.updateValues(meditationReason: self.selectedReason)
        }
    }
}

extension ReasonsBoxViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditationReasonList.count
    }
    

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.beginUpdates()
        okayButton.isEnabled = true
        tableView.endUpdates()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ReasonCell", for: indexPath) as! ReasonCell
        
        cell.titleLabel.text = meditationReasonList[indexPath.row].title
        cell.descriptionLabel.text = meditationReasonList[indexPath.row].description
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        self.selectedReason = meditationReasonList[indexPath.row]
        
        print(self.selectedReason)
    }
}
