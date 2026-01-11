//
//  AddThoughtVC.swift
//  RandomThought
//
//  Created by Can Haskan on 3.01.2026.
//

import UIKit
import FirebaseCore
import FirebaseFirestoreInternal

class AddThoughtVC: UIViewController, UITextViewDelegate {
    
    @IBOutlet private weak var segmentControl: UISegmentedControl!
    @IBOutlet private weak var userNameTxt: UITextField!
    @IBOutlet private weak var thoughtTxt: UITextView!
    @IBOutlet private weak var postBtn: UIButton!
    
    private var selectedCategory = ThoughtCategory.funny.rawValue
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        postBtn.layer.cornerRadius = 4
        thoughtTxt.layer.cornerRadius = 4
        thoughtTxt.text = "My random thought..."
        thoughtTxt.textColor = UIColor.lightGray
        thoughtTxt.delegate = self
        configureSegmentedControl()

    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.text = ""
        textView.textColor = UIColor.darkGray
    }
    
    private func configureSegmentedControl() {
        let orangeColor = UIColor(red: 245/255, green: 130/255, blue: 12/255, alpha: 1)
        segmentControl.selectedSegmentTintColor = orangeColor
        segmentControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        segmentControl.setTitleTextAttributes([.foregroundColor: orangeColor], for: .normal)
    }
    
    @IBAction func postBtnWasPressed(_ sender: Any) {
        guard let username = userNameTxt.text else {return}
        Firestore.firestore().collection(ThOUGHTS_REF).addDocument(data: [
            CATEGORY    : selectedCategory,
            NUM_COMMENTS : 0,
            NUM_LIKES    : 0,
            THOUGHT_TXT  : thoughtTxt.text,
            TIMESTAMP   : FieldValue.serverTimestamp(),
            USERNAME    : username
        ]) { error in
            if let error = error {
                debugPrint("Error adding document: \(error)")
            } else {
                self.navigationController?.popViewController(animated: true)
            }
        }
        
    }
    
    @IBAction func categoryChanged(_ sender: Any) {
        switch segmentControl.selectedSegmentIndex {
        case 0:
            selectedCategory = ThoughtCategory.funny.rawValue
        case 1:
            selectedCategory = ThoughtCategory.serious.rawValue
        default:
            selectedCategory = ThoughtCategory.crazy.rawValue
        }
    }
    

}
