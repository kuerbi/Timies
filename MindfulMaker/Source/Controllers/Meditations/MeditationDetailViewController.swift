//
//  MeditationDetailViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class MeditationDetailViewController: UIViewController {
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet var meditationHeader: UIStackView!
    
    var reminderHeader: UIView?
    var sectionsHeader: UIView?
    
    var meditationObject: MeditationObject?
    
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()

        reminderHeader = sectionHeader("Reminder")
        sectionsHeader = sectionHeader("Sections")
        
        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        titleLabel.text = meditationObject!.title
        subtitleLabel.text = meditationObject!.subtitle
                
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "SectionItemPreviewCell", bundle: nil), forCellReuseIdentifier: "SectionItemPreviewCell")
        tableView.register(UINib(nibName: "StatsCell", bundle: nil), forCellReuseIdentifier: "StatsCell")
        tableView.register(UINib(nibName: "ReminderCell", bundle: nil), forCellReuseIdentifier: "ReminderCell")

        tableView.backgroundColor = .clear
        
        tableView.contentInset.bottom = startMeditationButton.frame.height
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        navigationController?.interactivePopGestureRecognizer?.isEnabled = true
        
        tabBarController?.tabBar.isHidden = false
        
        meditation.playFirstMusic()
    }
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {    
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    func sectionHeader(_ text: String) -> UIView {
        let label = UILabel()
        
        label.text = text
        label.textColor = UIColor(named: "MyBlack")!
        label.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: 40.0))
        containerView.addSubview(label)
                        
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: containerView.topAnchor),
            label.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
        ])
        
        return containerView
    }
    
    func headerSection() -> UIView {
        meditationHeader.removeFromSuperview()

        let meditationHeader = meditationHeader!
                
        let headerView = UIView()
        
        meditationHeader.translatesAutoresizingMaskIntoConstraints = false

        headerView.addSubview(meditationHeader)

        NSLayoutConstraint.activate([
            meditationHeader.centerXAnchor.constraint(equalTo: headerView.centerXAnchor),
            meditationHeader.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 0.0)
        ])
   
        return headerView
    }
}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if section == 0 {
            return headerSection()
        } else if section == 1 {
            return reminderHeader
        } else {
            return sectionsHeader
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if section == 0 {
            return meditationHeader.frame.height
        } else {
            return reminderHeader?.frame.height ?? 0
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return 0
        }
        
        return section <= 1 ? 1 : meditationObject?.sectionObjects.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 1 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ReminderCell", for: indexPath) as! ReminderCell
            return cell
        } else if indexPath.section == 2 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
            
            if let section = meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
                           
                if let lastRow = meditationObject?.sectionObjects.count {
                    if indexPath.row == 0 {
                        let frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: 48)
                        
                        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: 16, height: 16))
                        
                        let maskLayer = CAShapeLayer()
                        maskLayer.path = maskPath.cgPath
                        
                        cell.contentView.layer.mask = maskLayer
                        cell.layer.cornerRadius = 16
                                                
                    } else if indexPath.row == lastRow - 1 {
                        cell.layer.shadowColor = UIColor.black.cgColor
                        cell.layer.shadowOffset = CGSize(width: 0, height: 3)
                        cell.layer.shadowOpacity = 0.2
                        cell.layer.shadowRadius = 0
                        cell.layer.cornerRadius = 16
                        
                        let frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: 42)
                        
                        let maskPath = UIBezierPath(roundedRect: frame, byRoundingCorners: [.bottomLeft, .bottomRight], cornerRadii: CGSize(width: 16, height: 16))
                        
                        let maskLayer = CAShapeLayer()
                        maskLayer.path = maskPath.cgPath
                        
                        cell.contentView.layer.mask = maskLayer
                    }
                }
                
                cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.getName()
                cell.valueLabel.text = section.getValue()
                
            }
            
            return cell
        }
        print("fool")
        return UITableViewCell()
    }
    
    
}
