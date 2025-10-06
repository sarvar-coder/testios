//
//  TaxitypeView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

class TaxitypeView: UIView {
    
    let viewModel = TaxiTypeViewModel()
    
    let segmentControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Hammasi", TaxiType.economic.rawValue, TaxiType.comfort.rawValue, TaxiType.business.rawValue])
        control.selectedSegmentIndex = 0
        control.translatesAutoresizingMaskIntoConstraints = false
        return control
    }()
    
    let scrollView = UIScrollView()
    let stackView = UIStackView()
    
    private lazy var firstCard = RideCardView(taxiModel: viewModel.firstCard)
    private lazy var secondCard = RideCardView(taxiModel: viewModel.secondCard)
    private lazy var thirdCard = RideCardView(taxiModel: viewModel.thirdCard)
    private lazy var fourthCard = RideCardView(taxiModel: viewModel.fourthCard)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        addSubview(segmentControl)
        addSubview(scrollView)
        scrollView.addSubview(stackView)
        setupSegmentedControll()
        setupScrollView()
        steupStackView()
        updateCardsForSelectedSegment()
    }
    
    private func setupSegmentedControll() {
        
        segmentControl.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
        
        NSLayoutConstraint.activate([
            segmentControl.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            segmentControl.centerXAnchor.constraint(equalTo: centerXAnchor),
            segmentControl.widthAnchor.constraint(equalToConstant: 300)
        ])
    }
    
    func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true
                
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: segmentControl.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
        ])
    }
    
    func steupStackView() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 16
        stackView.alignment = .center
        
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            
            
            firstCard.widthAnchor.constraint(equalToConstant: 300),
            secondCard.widthAnchor.constraint(equalToConstant: 300),
            thirdCard.widthAnchor.constraint(equalToConstant: 300),
            fourthCard.widthAnchor.constraint(equalToConstant: 300)
        ])
    }
    
    
    @objc private func segmentChanged() {
        updateCardsForSelectedSegment()
    }
    
    func updateCardsForSelectedSegment() {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        switch segmentControl.selectedSegmentIndex {
        case 0:
            stackView.addArrangedSubViews(firstCard, secondCard, thirdCard, fourthCard)
        case 1:
            stackView.addArrangedSubViews(firstCard, secondCard)
        case 2:
            stackView.addArrangedSubViews(thirdCard)
        case 3:
            stackView.addArrangedSubViews(fourthCard)
        default:
            break
        }
    }
}
