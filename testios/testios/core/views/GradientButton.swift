//
//  GradientButton.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class GradientButton: UIButton {
    private let gradientLayer = CAGradientLayer()
    let colors: [UIColor]
    
    init(colors: [UIColor]) {
        self.colors = colors
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }
    
    private func setup() {
        gradientLayer.colors = colors
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        gradientLayer.cornerRadius = 12
        layer.insertSublayer(gradientLayer, at: 0)
        clipsToBounds = true
        
    }
    
}
