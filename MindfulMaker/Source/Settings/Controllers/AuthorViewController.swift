//
//  HelloChangesViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 15.04.24.
//

import UIKit

class AuthorViewController: UIViewController {
    @IBOutlet weak var bodyView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var textView: UITextView!
    
    @IBOutlet weak var textViewHeightConstraint: NSLayoutConstraint!
    
    var titleText: String?
    var bodyText: String?
    
    init() {
        super.init(nibName: Self.identifier, bundle: Bundle(for: AuthorViewController.self))
       
        self.modalPresentationStyle = .overCurrentContext
        self.modalTransitionStyle = .crossDissolve
    }
    
    func configure(title: String, body: String) {
        self.titleText = title
        self.bodyText = body
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        bodyView.layer.cornerRadius = 16.0
        
        titleLabel.text = titleText
        textView.text = bodyText
        textView.frame = bodyView.frame
        
        print("VH \(textView.visibleSize.height)")
        print("CH \(textView.contentSize.height)")
        print("BH \( view.bounds.height)")

        textViewHeightConstraint.constant = min(textView.contentSize.height,   view.bounds.height * 0.75)
    }

    func show(completion: (() -> Void)? = nil) {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootViewController = window.rootViewController {
           rootViewController.present(self, animated: true, completion: completion)
            view.alpha = 0.5
        }
    }
    
    @IBAction func okayTouchUpInside(_ sender: Any) {
        dismiss(animated: true)
    }
    
}
