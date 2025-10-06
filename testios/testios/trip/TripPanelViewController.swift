//
//  TripPanelViewController.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 04/10/25.
//
import Contacts
import ContactsUI
import Foundation
import UIKit

class TripPanelViewViewController: UIViewController, CNContactPickerDelegate {
    
    let scrollView = UIScrollView()
    let stackView = UIStackView()
    let addressView = AddressView()
    let taxiTypeView = TaxitypeView()
    let commentView = WriteCommentView()
    let serviceView = ServiceView()
    let paymentView = PaymentView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.backGroundColor
        configure()
        layout()
    }
    
    private func configure() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = false
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.spacing = 12
        stackView.axis = .vertical
                
        addressView.translatesAutoresizingMaskIntoConstraints = false
        taxiTypeView.translatesAutoresizingMaskIntoConstraints = false
        commentView.translatesAutoresizingMaskIntoConstraints = false
        commentView.layer.cornerRadius = 15
        serviceView.translatesAutoresizingMaskIntoConstraints = false
        
        paymentView.translatesAutoresizingMaskIntoConstraints = false
        paymentView.layer.cornerRadius = 20
        paymentView.layer.maskedCorners = [ .layerMinXMinYCorner, .layerMaxXMinYCorner]
        paymentView.clipsToBounds = true
        paymentView.layer.shadowColor = UIColor.black.cgColor
        paymentView.layer.shadowOpacity = 0.1
        paymentView.layer.shadowRadius = 8
        paymentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(didTap))
        serviceView.friendLabel.addGestureRecognizer(tap)
        serviceView.friendLabel.isUserInteractionEnabled = true
        let additionTapped = UITapGestureRecognizer(target: self, action: #selector(additionalTapped))
        serviceView.additionalLabel.addGestureRecognizer(additionTapped)
        serviceView.additionalLabel.isUserInteractionEnabled = true
    }
    
    @objc func didTap() {
        let vc = CNContactPickerViewController()
        vc.delegate = self
        present(vc, animated: true)
    }
    
    

    func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
        print("✅ Selected contact:", contact.givenName, contact.familyName)
    }
    
    func contactPickerDidCancel(_ picker: CNContactPickerViewController) {
        print("sdkjbvks")
    }
    
    @objc func additionalTapped() {
        let vc = OptionViewController()
        vc.modalPresentationStyle = .pageSheet
        
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.prefersGrabberVisible = true
        }
        
        present(vc, animated: true)
    }

    
    private func layout() {
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)
        stackView.addArrangedSubview(addressView)
        stackView.addArrangedSubview(taxiTypeView)
        stackView.addArrangedSubview(commentView)
        stackView.addArrangedSubview(serviceView)
        view.addSubview(paymentView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                        
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            stackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            paymentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            paymentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            paymentView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        NSLayoutConstraint.activate([
            addressView.topAnchor.constraint(equalToSystemSpacingBelow: stackView.safeAreaLayoutGuide.topAnchor, multiplier: 2),
            addressView.trailingAnchor.constraint(equalTo: stackView.trailingAnchor),
            addressView.leadingAnchor.constraint(equalTo: stackView.leadingAnchor),
            addressView.heightAnchor.constraint(equalToConstant: 100),
          
            taxiTypeView.topAnchor.constraint(equalToSystemSpacingBelow: addressView.bottomAnchor, multiplier: 1),
            taxiTypeView.leadingAnchor.constraint(equalToSystemSpacingAfter: stackView.leadingAnchor, multiplier: 1),
            taxiTypeView.trailingAnchor.constraint(equalToSystemSpacingAfter: stackView.trailingAnchor, multiplier: -1),
            taxiTypeView.heightAnchor.constraint(equalToConstant: 250),
            
            commentView.topAnchor.constraint(equalToSystemSpacingBelow: taxiTypeView.bottomAnchor, multiplier: 1),
            commentView.leadingAnchor.constraint(equalToSystemSpacingAfter: stackView.leadingAnchor, multiplier: 1),
            stackView.trailingAnchor.constraint(equalToSystemSpacingAfter: commentView.trailingAnchor, multiplier: 1),
            commentView.heightAnchor.constraint(equalToConstant: 50),
            
            serviceView.topAnchor.constraint(equalToSystemSpacingBelow: commentView.bottomAnchor, multiplier: 1),
            serviceView.leadingAnchor.constraint(equalToSystemSpacingAfter: stackView.leadingAnchor, multiplier: 1),
            stackView.trailingAnchor.constraint(equalToSystemSpacingAfter: serviceView.trailingAnchor, multiplier: 1)
        ])
    }
}
