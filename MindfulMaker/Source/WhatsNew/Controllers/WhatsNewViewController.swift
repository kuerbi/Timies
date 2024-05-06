//
//  WhatsNewViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 16.04.24.
//

import UIKit

class WhatsNewViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var bodyView: UIView!
    
    let service = WhatsNewService()
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: WhatsNewViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // View
        view.backgroundColor = view.backgroundColor?.withAlphaComponent(0.5)
        bodyView.layer.cornerRadius = K.cornerRadius
    
        service.loadFeaturesList()

        tableView.dataSource = self
        tableView.rowHeight = UITableView.automaticDimension;
        tableView.estimatedRowHeight = WhatsNewCell.height
        tableView.register(UINib(nibName: WhatsNewCell.identifier, bundle: nil), forCellReuseIdentifier: WhatsNewCell.identifier)
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
    }
    
    
    @IBAction func LikeItTouchUpInside(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

extension WhatsNewViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return service.news.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: WhatsNewCell.identifier, for: indexPath) as! WhatsNewCell
        
        cell.configure(with: service.news[indexPath.row])

        return cell
    }
}
