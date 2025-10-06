//
//  TextFieldView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class TextFieldView: UIView {
    
    let image: UIImage
    let text: String
    
    let stackView = UIStackView()
    let iconImage = UIImageView()
    let textField = UITextField()
    
    
    init(image: UIImage, text: String) {
        self.image = image
        self.text = text
        super.init(frame: .zero)
        configure()
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        
        backgroundColor = .white
        layer.cornerRadius = 20
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowRadius = 8
        layer.shadowOffset = CGSize(width: 0, height: -2)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        
        iconImage.translatesAutoresizingMaskIntoConstraints = false
        iconImage.image = image
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.text = text
    }
    
    private func layout() {
        addSubview(stackView)
        stackView.addArrangedSubview(iconImage)
        stackView.addArrangedSubview(textField)
        
        NSLayoutConstraint.activate([
            
            stackView.leadingAnchor.constraint(equalToSystemSpacingAfter: safeAreaLayoutGuide.leadingAnchor, multiplier: 1),
            stackView.trailingAnchor.constraint(equalToSystemSpacingAfter: safeAreaLayoutGuide.trailingAnchor, multiplier: -1),
            stackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 14),
            stackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -14),
            
            iconImage.widthAnchor.constraint(equalToConstant: 24),
            iconImage.heightAnchor.constraint(equalToConstant: 24),
            
        ])
    }
}
