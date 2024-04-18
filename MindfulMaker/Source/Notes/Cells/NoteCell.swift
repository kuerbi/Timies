//
//  NoteViewCell.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 12.04.24.
//

import UIKit
import IQKeyboardManagerSwift

enum NoteCellAction {
    case done
    case cancel
}

class NoteCell: UITableViewCell {
    static let height: CGFloat = 90
    
    // @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var textView: UITextView!
    
    let dateFormatter = DateFormatter()
    
    var noteChanged: ((_ note: Note, _ number: Int) -> Void)?
    var toolbarTapped: ((_ action: NoteCellAction) -> Void)?
    var note: Note?
    
    var dateLabel: UILabel!
    
    lazy var keyboardToolBar: UIToolbar = {
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 42))
                
        toolbar.sizeToFit()
        
        let closeButton = UIBarButtonItem(title: "Cancel".localized(), style: .plain, target: self, action: #selector(toolbarCancelButtonTapped))
        
        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        
        let doneButton = UIBarButtonItem(title: "Done".localized(), style: .done, target: self, action: #selector(toolbarDoneButtonTapped))
        
        toolbar.items = [closeButton, flexSpace, doneButton]
        
        return toolbar
    }()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
        dateLabel = UILabel()
        dateLabel.frame = CGRect(x: 0, y: 12, width: contentView.bounds.width, height: 32)
        dateLabel.textAlignment = .center
        dateLabel.textColor = K.Colors.myBlack
        dateFormatter.dateFormat = "date_time_format_at".localized()
        
        textView.delegate = self
        textView.inputAccessoryView = keyboardToolBar
        textView.backgroundColor = K.Colors.note
        textView.textContainerInset = UIEdgeInsets(top: 50, left: 12, bottom: 0, right: 12)
        textView.contentInset = .zero
        textView.addSubview(dateLabel)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        dateLabel.frame = CGRect(x: 0, y: 12, width: contentView.bounds.width, height: 32)
    }
    

    
    func configure(with note: Note) {
        self.note = note
        
        dateLabel.text = dateFormatter.string(from: note.date!)
        textView.text = note.text
    }
    
    
    
    @objc func toolbarDoneButtonTapped(_ sender: UIBarButtonItem) {
        toolbarTapped?(.done)
    }
    
    @objc func toolbarCancelButtonTapped(_ sender: UIBarButtonItem) {
        toolbarTapped?(.cancel)
    }
}

extension NoteCell: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        guard let note = self.note else { return }
                
        if let tableView = self.superview as? UITableView {
            if let indexPath = tableView.indexPath(for: self) {
                noteChanged?(note.copyWithText(text: textView.text), indexPath.row)
                tableView.beginUpdates()
                tableView.endUpdates()
            }
        }
    }
}

