//
//  ServiceCardView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit


class ServiceView: UIView {
    let stackView = UIStackView()
    let friendLabel = ServiceCardView(text: "Boshqa odam nomiga buyurtma")
    let additionalLabel = ServiceCardView(text: "Qo'shimcha imkoniyat")
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        
        friendLabel.translatesAutoresizingMaskIntoConstraints = false
        additionalLabel.translatesAutoresizingMaskIntoConstraints = false
        
        friendLabel.layer.cornerRadius = 15
        additionalLabel.layer.cornerRadius = 15
    }
    
    func layout() {
        addSubview(stackView)
        stackView.addArrangedSubViews(friendLabel, additionalLabel)
        
        NSLayoutConstraint.activate([
            
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            friendLabel.heightAnchor.constraint(equalToConstant: 80),
            additionalLabel.heightAnchor.constraint(equalToConstant: 80),
        ])
    }
}

class ServiceCardView: UIView {
    let text: String
    let titleLabel = UILabel()
    
    init(text: String) {
        self.text = text
        super.init(frame: .zero)
        setup()
        backgroundColor = .white
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setup() {
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.textColor = .label
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        titleLabel.text = text
        titleLabel.numberOfLines = 2
        titleLabel.lineBreakMode = .byWordWrapping
        
        addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            
//            titleLabel.topAnchor.constraint(equalToSystemSpacingBelow: topAnchor, multiplier: 1),
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalToSystemSpacingAfter: leadingAnchor, multiplier: 1),
            trailingAnchor.constraint(equalToSystemSpacingAfter: titleLabel.trailingAnchor, multiplier: 1),
        ])
    }
    
}
