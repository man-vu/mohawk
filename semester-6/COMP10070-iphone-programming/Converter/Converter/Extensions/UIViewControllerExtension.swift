//
//  UIViewControllerExtension.swift
//  Converter
//
//  Created by Man Vu Minh on 2021-03-06.
//

import Foundation
import UIKit

// Demonstrate understanding of extensions in Swift
extension UIViewController: UITextFieldDelegate {
    func getNumberFormatter(digits: Int) -> NumberFormatter {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        numberFormatter.minimumFractionDigits = digits
        numberFormatter.maximumFractionDigits = digits
        return numberFormatter
    }
    
    func measurementFormatter(unit: UnitTemperature) -> String {
        return unit == .celsius ? "℃" : "℉"
    }
    
    func measurementFormatter(unit: UnitLength) -> String {
        return unit == .miles ? "mi" : "km"
    }
    
    func measurementFormatter(unit: Currency) -> String {
        return unit == .CAD ? "CAD" : "USD"
    }
    
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let existingTextHasDecimalSeparator = textField.text?.range(of: ".")
        let replacementTextHasDecimalSeparator = string.range(of: ".")
        
        if existingTextHasDecimalSeparator != nil, replacementTextHasDecimalSeparator != nil
        {
            return false
        } else {
            return true
        }
    }
}
