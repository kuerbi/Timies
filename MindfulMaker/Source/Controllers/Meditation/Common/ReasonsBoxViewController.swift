//
//  ReasonsAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import Foundation
import UIKit
import Combine

final class ReasonsBoxViewController: UIViewController {
    static let identifier = "ReasonsBoxViewController"
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var viewForPlaceholder: UIView!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var okayButton: UIButton!
    
    var tableView: UITableView?
    var completion: (() -> Void)?

    init() {
        super.init(nibName: ReasonsBoxViewController.identifier, bundle: Bundle(for: ReasonsBoxViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        containerView.backgroundColor = .clear
        viewForPlaceholder.backgroundColor = .red
        
        print(containerView.frame)
        
        setupTableView()
        setupContentView()
    }
        
    func setupTableView() {
        tableView = UITableView(frame: containerView.frame)
        
        containerView.removeFromSuperview()
        viewForPlaceholder.insertSubview(tableView!, at: 0)

        tableView?.dataSource = self
        tableView?.delegate = self
        tableView?.register(UINib(nibName: ReasonCell.identifier, bundle: nil), forCellReuseIdentifier: ReasonCell.identifier)
        tableView?.separatorStyle = .none
        tableView?.allowsSelection = true
        tableView?.showsVerticalScrollIndicator = false
        tableView?.showsHorizontalScrollIndicator = false
        tableView?.bounces = false
        tableView?.backgroundColor = UIColor.clear
    }
    
    func setupContentView() {
        contentView.layer.cornerRadius = 16
    }
    
    func show(animated: Bool, completion: @escaping () -> Void) {
        self.completion = completion
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: animated, completion: nil)
        }
    }
    
    @IBAction func okayButtonPressed(_ sender: UIButton) {
        completion!()
        dismiss(animated: true)
    }
}

extension ReasonsBoxViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditationReasonList.count
    }
    

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // TODO: Braucht man das hier beginUpdates und endUpdates?
        tableView.beginUpdates()
                
        okayButton.isEnabled = true
        
        tableView.endUpdates()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ReasonCell.identifier, for: indexPath) as! ReasonCell
        
        cell.titleLabel.text = meditationReasonList[indexPath.row].title
        cell.descriptionLabel.text = meditationReasonList[indexPath.row].description
        
        return cell
    }
    
    
}
