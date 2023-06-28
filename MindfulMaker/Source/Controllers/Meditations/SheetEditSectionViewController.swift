//
//  SheetEditSectionViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 28.06.23.
//

import UIKit

class SheetEditSectionViewController: UIViewController, UISheetPresentationControllerDelegate {
    
  
    override func viewDidLoad() {
        super.viewDidLoad()

        sheetPresentationController?.detents = [.medium()]
        sheetPresentationController?.delegate = self
        sheetPresentationController?.selectedDetentIdentifier = .medium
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
