//
//  Extension.swift
//  Hockey Tracker
//
//  Created by Man Vu Minh on 2021-03-07.
//

import Foundation
import UIKit

extension UIViewController {
    func getNumberFormatter(digits: Int) -> NumberFormatter {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        numberFormatter.minimumFractionDigits = digits
        numberFormatter.maximumFractionDigits = digits
        return numberFormatter
    }
    
    func getDateFormatter() -> DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter
    }
}
