//
//  DistanceViewController.swift
//  Converter
//
//  Created by Man Vu Minh on 2021-03-06.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

class DistanceViewController: UIViewController {
    @IBOutlet weak var textField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    
    var distanceValue: Measurement<UnitLength>? {
        didSet {
            updateResultLabel() // Update UI as soon as this variable is updated
        }
    }
    
    // Use computed property to calculate the converted distance
    var convertedValue: Measurement<UnitLength>? {
        if let value = distanceValue {
            if value.unit == .kilometers {
                return distanceValue?.converted(to: .miles)
            } else {
                return distanceValue?.converted(to: .kilometers)
            }
        } else {
            return nil
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("DistanceViewController is loaded.")
    }
    
    func updateResultLabel() {
        if let value = convertedValue {
            resultLabel.text = "\(distanceValue!) is \(getNumberFormatter(digits: 1).string(from: NSNumber(value: value.value))!) \(measurementFormatter(unit: value.unit))"
        } else {
            resultLabel.text = "Unable to convert \(textField.text ?? "")"
        }
    }
    
    @IBAction func convertKMToMiles(_ sender: UIButton) {
        if let text = textField.text, let value = Double(text) {
            distanceValue = Measurement(value: value, unit: .kilometers)
        } else {
            distanceValue = nil
        }
    }
    
    @IBAction func convertMilesToKM(_ sender: UIButton) {
        if let text = textField.text, let value = Double(text) {
            distanceValue = Measurement(value: value, unit: .miles)
        } else {
            distanceValue = nil
        }
     }
    
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        textField.resignFirstResponder()
    }
}
