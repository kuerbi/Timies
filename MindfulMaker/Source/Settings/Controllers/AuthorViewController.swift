//
//  AuthorController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.04.24.
//

import Foundation

import UIKit

class AuthorViewController: UIViewController {
    
    @IBOutlet weak var textView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        textView.text = "AUTHOR_INFO".localized()
    }
    
}
