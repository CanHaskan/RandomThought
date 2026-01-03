//
//  AddThoughtVC.swift
//  RandomThought
//
//  Created by Can Haskan on 3.01.2026.
//

import UIKit

class AddThoughtVC: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var segmentControl: UISegmentedControl!
    @IBOutlet weak var userNameTxt: UITextField!
    @IBOutlet weak var thoughtTxt: UITextView!
    @IBOutlet weak var postBtn: UIButton!
    
    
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
    }
    
    @IBAction func categoryChanged(_ sender: Any) {
    }
    

}
