//
//  CurrencyViewController.swift
//  Converter
//
//  Created by Man Vu Minh on 2021-03-06.
//
//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.


import UIKit

// Demonstrate understanding of enumerations in Swift
enum Currency {
    case CAD
    case USD
}

class CurrencyViewController: UIViewController {
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    
    final var currencyFactor = 0.746897
    
    // Demonstrate understanding of tuple in Swift
    var currencyValue: (Double, Currency)? {
        didSet {
            updateResultLabel() // Update UI as soon as this variable is updated
        }
    }
    
    // Use computed property to calculate the converted currency
    var convertedValue: (Double, Currency)? {
        if let value = currencyValue {
            if (currencyValue?.1 == Currency.CAD) {
                return (value.0 * (1 / currencyFactor), .USD)
            } else {
                return (value.0 * currencyFactor, .CAD)
            }
        } else {
            return nil
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("CurrencyViewController is loaded.")
    }
    
    func updateResultLabel() {
        if let value = convertedValue {
            let nf = getNumberFormatter(digits: 2)
            resultLabel.text = "$\(textField.text!) \(measurementFormatter(unit: value.1)) is $\(nf.string(from: NSNumber(value: value.0))!) \(measurementFormatter(unit: value.1))"
        } else {
            resultLabel.text = "Unable to convert \(textField.text ?? "")"
        }
    }
    
    
    @IBAction func convertCADtoUSD(_ sender: UIButton) {
        if let text = textField.text, let value = Double(text) {
            currencyValue = (value, .CAD)
        } else {
            currencyValue = nil
        }
    }
    
    
    @IBAction func convertUSDToCAD(_ sender: UIButton) {
        if let text = textField.text, let value = Double(text) {
            currencyValue = (value, .USD)
        } else {
            currencyValue = nil
        }
    }
    
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        textField.resignFirstResponder()
    }
}
