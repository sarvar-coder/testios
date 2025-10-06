//
//  RideCardView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class RideCardView: UIView {
    
    let taxiModel: TaxiTypeModel
    
    private let titleLabel = UILabel()
    private let peopleLabel = UILabel()
    private let newPriceLabel = UILabel()
    private let timeLabel = UILabel()
    private let carTypeLabel = UILabel()
    private let carImageView = UIImageView()
    private let locationIcon = UIImageView()
    private let gradientBorder = CAGradientLayer()
    
    init(taxiModel: TaxiTypeModel) {
        self.taxiModel = taxiModel
        super.init(frame: .zero)
        setupView()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override var intrinsicContentSize: CGSize {
        return CGSize(width: 300, height: 180)
    }
    
    private func setupView() {
        
        layer.cornerRadius = 20
        layer.masksToBounds = true
        backgroundColor = .white
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.1
        layer.shadowRadius = 6
        layer.shadowOffset = CGSize(width: 0, height: 3)
        
        titleLabel.text = taxiModel.title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)
        
        
        let peopleIcon = UIImageView(image: taxiModel.icon)
        peopleIcon.tintColor = .systemBlue
        peopleIcon.widthAnchor.constraint(equalToConstant: 24).isActive = true
        peopleIcon.heightAnchor.constraint(equalToConstant: 24).isActive = true
        peopleLabel.text = "\(taxiModel.peopleQuantity) kishilik"
        peopleLabel.font = UIFont.systemFont(ofSize: 15)
        peopleLabel.textColor = .systemBlue
        
        let peopleStack = UIStackView(arrangedSubviews: [peopleIcon, peopleLabel])
        peopleStack.spacing = 6
        peopleStack.alignment = .center
        
        newPriceLabel.text = "\(taxiModel.price) so’m"
        newPriceLabel.font = UIFont.boldSystemFont(ofSize: 20)
        newPriceLabel.textColor = .black
        
        
        let timeIcon = UIImageView(image: UIImage(systemName: "clock"))
        timeIcon.tintColor = .gray
        timeIcon.widthAnchor.constraint(equalToConstant: 24).isActive = true
        timeIcon.heightAnchor.constraint(equalToConstant: 24).isActive = true
        timeLabel.text = "\(taxiModel.duration) minut"
        timeLabel.font = UIFont.systemFont(ofSize: 14)
        timeLabel.textColor = .gray
        
        
        let timeStack = UIStackView(arrangedSubviews: [timeIcon, timeLabel])
        timeStack.spacing = 5
        timeStack.alignment = .center
        
        
        carTypeLabel.text = taxiModel.cars
        carTypeLabel.font = UIFont.systemFont(ofSize: 13)
        carTypeLabel.textColor = .gray
        
        
        carImageView.image = ImageManager.car
        carImageView.contentMode = .scaleAspectFit
        
        locationIcon.image = UIImage(systemName: "mappin.and.ellipse")
        locationIcon.tintColor = .white
        locationIcon.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        locationIcon.layer.cornerRadius = 14
        locationIcon.layer.masksToBounds = true
        
        
        let leftStack = UIStackView(arrangedSubviews: [
            titleLabel,
            peopleStack,
            newPriceLabel,
            timeStack,
            carTypeLabel
        ])
        leftStack.axis = .vertical
        leftStack.spacing = 4
        
        let contentStack = UIStackView(arrangedSubviews: [leftStack, carImageView])
        contentStack.axis = .horizontal
        contentStack.alignment = .center
        contentStack.spacing = 8
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(contentStack)
        addSubview(locationIcon)
        
        let blueGradient = CAGradientLayer()
        blueGradient.colors = [UIColor.systemBlue.cgColor, UIColor.systemTeal.cgColor]
        blueGradient.startPoint = CGPoint(x: 0, y: 0)
        blueGradient.endPoint = CGPoint(x: 1, y: 1)
        blueGradient.frame = CGRect(x: bounds.width/2, y: 0, width: bounds.width/2, height: bounds.height)
        blueGradient.cornerRadius = 20
        blueGradient.masksToBounds = true
        layer.insertSublayer(blueGradient, at: 0)
        
        NSLayoutConstraint.activate([
            contentStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            contentStack.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            contentStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            
            carImageView.widthAnchor.constraint(equalToConstant: 140),
            carImageView.heightAnchor.constraint(equalToConstant: 90),
            
            locationIcon.topAnchor.constraint(equalTo: topAnchor, constant: 10),
            locationIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            locationIcon.widthAnchor.constraint(equalToConstant: 28),
            locationIcon.heightAnchor.constraint(equalToConstant: 28)
        ])
    }
    
    private func setupLayout() {}
}
