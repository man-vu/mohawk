//
//  DetailViewController.swift
//  Hockey Tracker
//
//  Created by Man Vu Minh on 2021-03-07.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

class DetailViewController: UIViewController, UITextFieldDelegate {
    var game: Game! {
        didSet {
            navigationItem.title = game.opponent
        }
    }
    
    @IBOutlet weak var opponentTextField: UITextField!
    @IBOutlet weak var assistsTextField: UITextField!
    @IBOutlet weak var goalsTextField: UITextField!
    @IBOutlet weak var plusMinusTextField: UITextField!
    @IBOutlet weak var gameDatePicker: UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("DetailViewController is loaded")
        // If the return key, the keyboard should be dismissed.
        self.opponentTextField.delegate = self

        if (game.opponent != "") {
            // If the current game has an opponent, the navigationItem title should look like this.
            opponentTextField.text = game.opponent
            assistsTextField.text = "\(game.assists)"
            goalsTextField.text = "\(game.goals)"
            plusMinusTextField.text = "\(game.plusMinus)"
            gameDatePicker.date = game.gameDate
        } else {
            // If the current game doesn't have an opponent, the navigationItem title should look like this.
            navigationItem.title = "New Game"
        }

        // Do any additional setup after loading the view.
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // If the return key or background are tapped, the keyboard should be dismissed.
        self.view.endEditing(true)
            return false
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        print("DetailViewController will disappear")
        if let opponent = opponentTextField.text, opponent != "" {
                game.opponent = opponent
            let nf = getNumberFormatter(digits: 2)
            
            if let value = nf.number(from: assistsTextField.text!) {
                game.assists = value.intValue
            }
            
            if let value = nf.number(from: goalsTextField.text!) {
                game.goals = value.intValue
            }
            
            if let value = nf.number(from: plusMinusTextField.text!) {
                game.plusMinus = value.intValue
            }
            
            game.gameDate = gameDatePicker.date
        }
    }
    
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        assistsTextField.resignFirstResponder()
        goalsTextField.resignFirstResponder()
        plusMinusTextField.resignFirstResponder()
        gameDatePicker.resignFirstResponder()
    }
}
