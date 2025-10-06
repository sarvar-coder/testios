//
//  MainViewController.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 03/10/25.
//

import UIKit
import MapKit

class MainViewController: UIViewController {
    
    let mapView = MapView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        configure()
        layout()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        setupTripPanelVC()
    }
    
    private func configure() {
        mapView.translatesAutoresizingMaskIntoConstraints = false
        
    }
    
    private func layout() {
        view.addSubview(mapView)
        
        
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }
    
    private func setupTripPanelVC() {
        
        let tripPanelVC = TripPanelViewViewController()
        tripPanelVC.modalPresentationStyle = .pageSheet
        tripPanelVC.presentationController?.delegate = self
        
        if let sheetVC = tripPanelVC.sheetPresentationController {
            sheetVC.detents = [.small, .medium(), .large()]
            sheetVC.prefersGrabberVisible = true
            sheetVC.largestUndimmedDetentIdentifier = .medium
            sheetVC.selectedDetentIdentifier = UISheetPresentationController.Detent.small.identifier
            sheetVC.preferredCornerRadius = 25
            sheetVC.prefersScrollingExpandsWhenScrolledToEdge = false
        }
       
        present(tripPanelVC, animated: true)
    }
}

extension MainViewController: UIAdaptivePresentationControllerDelegate {
    func presentationControllerShouldDismiss(_ presentationController: UIPresentationController) -> Bool {
        return false
    }
}
