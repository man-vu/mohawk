//
//  TemperatureViewController.swift
//  Converter
//
//  Created by Man Vu Minh on 2021-03-06.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

class TemperatureViewController: UIViewController {
    @IBOutlet weak var temperatureTextField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!
    
    var temperatureValue: Measurement<UnitTemperature>? {
        didSet {
            updateResultLabel() // Update UI as soon as this variable is updated
        }
    }
    
    // Use computed property to calculate the converted temperature
    var convertedValue: Measurement<UnitTemperature>? {
        if let value = temperatureValue {
            if value.unit == .celsius {
                return temperatureValue?.converted(to: .fahrenheit)
            } else {
                return temperatureValue?.converted(to: .celsius)
            }
        } else {
            return nil
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("TemperatureViewController is loaded.")
    }
    
    func updateResultLabel() {
        if let value = convertedValue {
            resultLabel.text = "\(temperatureValue!) is \(getNumberFormatter(digits: 1).string(from: NSNumber(value: value.value))!)\(measurementFormatter(unit: value.unit))"
        } else {
            resultLabel.text = "Unable to convert \(temperatureTextField.text ?? "")"
        }
    }
    
    @IBAction func convertCtoF(_ sender: UIButton) {
        if let text = temperatureTextField.text, let value = Double(text) {
            temperatureValue = Measurement(value: value, unit: .celsius)
        } else {
            temperatureValue = nil
        }
    }
    
    @IBAction func convertFtoC(_ sender: UIButton) {
        if let text = temperatureTextField.text, let value = Double(text) {
            temperatureValue = Measurement(value: value, unit: .fahrenheit)
        } else {
            temperatureValue = nil
        }
    }
    
    @IBAction func dismissKeyboard(_ sender: UITapGestureRecognizer) {
        temperatureTextField.resignFirstResponder()
    }
}

