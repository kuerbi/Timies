//
//  MeditationDetailViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 24.06.23.
//

import UIKit

class MeditationDetailViewController: UIViewController {
    @IBOutlet weak var startMeditationButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    var meditationObject: MeditationObject?
    
    let meditation = MeditationService.main
    
    override func viewDidLoad() {
        super.viewDidLoad()

        startMeditationButton.tintColor = UIColor(named: "MyGreen")
        
        titleLabel.text = meditationObject!.title
        subtitleLabel.text = meditationObject!.subtitle
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "SectionItemPreviewCell", bundle: nil), forCellReuseIdentifier: "SectionItemPreviewCell")
        tableView.backgroundColor = .clear
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
                
        navigationController?.navigationBar.isHidden = false
        tabBarController?.tabBar.isHidden = false
    }
    
    @IBAction func startMeditationButtonPressed(_ sender: UIButton) {
        meditation.initWithDataFromRealm(meditationObject!)
    
        performSegue(withIdentifier: K.Segues.goToMeditation, sender: self)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

//MARK: - TableViewDelegates
extension MeditationDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return meditationObject?.sectionObjects.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SectionItemPreviewCell", for: indexPath) as! SectionItemPreviewCell
        
        if let section = meditationObject?.sectionObjects[indexPath.row].toMeditationSection() {
       
            
            cell.titleLabel.text = indexPath.row == 0 ? "Prepare" : section.getName()
            cell.valueLabel.text = section.getValue()
            
        }
        
        return cell
    }
    
    
}
