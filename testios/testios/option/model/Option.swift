//
//  Option.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation

import UIKit

struct Option {
    let title: String
    var value: String? = nil
    var isOn: Bool = false
    var isChecked: Bool = false
    var icon: UIImage? = nil
}

enum SectionType {
    case switchOptions(title: String, options: [Option])
    case checkboxOptions(title: String, options: [Option])
}
