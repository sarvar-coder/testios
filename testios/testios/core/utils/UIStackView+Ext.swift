//
//  UIStackView+Ext.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

extension UIStackView {
    func addArrangedSubViews(_ views: UIView...) {
        for view in views {
            addArrangedSubview(view)
        }
    }
}
