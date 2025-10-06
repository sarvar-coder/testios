//
//  AddressView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class AddressView: UIView {
    
    let stackView = UIStackView()
    let currentTextFiled = TextFieldView(image: ImageManager.geolocation!, text: "Bodomzor")
    let finalTextFiled = TextFieldView(image: ImageManager.flag!, text: "Moliya Insituti")
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.alignment = .center
        
        currentTextFiled.translatesAutoresizingMaskIntoConstraints = false
        
        
        finalTextFiled.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func layout() {
        addSubview(stackView)
        stackView.addArrangedSubview(currentTextFiled)
        stackView.addArrangedSubview(finalTextFiled)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalToSystemSpacingBelow: topAnchor, multiplier: 1),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            currentTextFiled.widthAnchor.constraint(equalToConstant: 348),
            finalTextFiled.widthAnchor.constraint(equalToConstant: 348)
        ])
    }
    
}
