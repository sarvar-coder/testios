//
//  PaymentView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class PaymentView: UIView {
        
    private let iconImageView: UIImageView = {
        let imageView = UIImageView(image: ImageManager.cash)
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Naqd pulda"
        label.font = .systemFont(ofSize: 17, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let rightPointerImage: UIImageView = {
        let imageView = UIImageView(image: ImageManager.rightPointer)
        imageView.tintColor = .systemGray3
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let orderButton = UIButton(type: .system)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
    }
    
    private func configure() {
        backgroundColor = .white
        orderButton.setTitle("Taxi buyurtma berish", for: .normal)
        orderButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        orderButton.setTitleColor(.white, for: .normal)
        orderButton.layer.cornerRadius = 12
        orderButton.clipsToBounds = true
        orderButton.backgroundColor = UIColor.darkBlue
        orderButton.translatesAutoresizingMaskIntoConstraints = false
        
        orderButton.addTarget(self, action: #selector(tapOrderButton), for: .touchUpInside)
    }
    
    private func layout() {
        let topView = UIStackView(arrangedSubviews: [iconImageView, titleLabel, UIView(), rightPointerImage])
        topView.axis = .horizontal
        topView.spacing = 8
        topView.alignment = .center
        topView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(topView)
        addSubview(orderButton)
        
        NSLayoutConstraint.activate([
            topView.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            topView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            topView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
        ])
        
        NSLayoutConstraint.activate([
            orderButton.topAnchor.constraint(equalTo: topView.bottomAnchor, constant: 12),
            orderButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            orderButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            orderButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -16),
            orderButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    @objc func tapOrderButton() {
        print("Tapped")
    }
}
