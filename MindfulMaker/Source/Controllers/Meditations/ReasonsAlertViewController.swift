//
//  ReasonsAlertViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 27.06.23.
//

import UIKit

class ReasonsAlertViewController: UIViewController {
    @IBOutlet weak var placeholderView: UIView!
    @IBOutlet weak var stackView: UIStackView!
    @IBOutlet weak var containerView: UIView!
    
    @IBOutlet weak var okayButton: UIButton!
    
    var tableView: UITableView?
    
    init() {
        super.init(nibName: "ReasonsAlertViewController", bundle: Bundle(for: ReasonsAlertViewController.self))
       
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
        
        stackView.insertSubview(tableView!, at: 0)

        tableView?.dataSource = self
        tableView?.delegate = self
        tableView?.register(UINib(nibName: "ReasonCell", bundle: nil), forCellReuseIdentifier: "ReasonCell")
        tableView?.separatorStyle = .none
        tableView?.allowsSelection = true
        tableView?.showsVerticalScrollIndicator = false
        tableView?.showsHorizontalScrollIndicator = false
        tableView?.bounces = false
    }
    
    func setupContainerView() {
        containerView.layer.cornerRadius = 16
    }

    func show() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: nil)
           view.alpha = 0.5
        }
    }
    
    
    @IBAction func okayButtonPressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

extension ReasonsAlertViewController: UITableViewDelegate, UITableViewDataSource {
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
        
//        cell.titleLabel.numberOfLines = 0
//        cell.titleLabel.lineBreakMode = NSLineBreakMode.byWordWrapping
//        cell.titleLabel.sizeToFit()
        
        cell.descriptionLabel.text = meditationReasonList[indexPath.row].description
        
        return cell
    }
}
