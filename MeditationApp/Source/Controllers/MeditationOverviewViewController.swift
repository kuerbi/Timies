//
//  MeditationOverviewViewController.swift
//  MeditationApp
//
//  Created by Michael Golenia on 18.06.23.
//

import UIKit

class MeditationOverviewViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    var selectedRow: Int = -1
    
    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: "MeditationCell", bundle: nil), forCellReuseIdentifier: "MeditationCell")
        tableView.backgroundColor = UIColor.clear
        
        let indexPath = IndexPath(row: 2, section: 0)
        
        tableView.selectRow(at: indexPath, animated: false, scrollPosition: .bottom)
        
        UITableViewCell.appearance().selectedBackgroundView = UIView()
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

//MARK: - TableView
extension MeditationOverviewViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
          return 15
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MeditationCell", for: indexPath) as! MeditationCell
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Handle cell selection
        
        if(selectedRow == indexPath.row) {
            print("Open Meditation")
        } else {
            selectedRow = indexPath.row
        }
        
        print("Selected row: \(indexPath.row + 1)")
    }
}
