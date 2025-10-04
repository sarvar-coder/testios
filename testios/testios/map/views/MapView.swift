//
//  MapView.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 03/10/25.
//

import Foundation
import MapKit
import SwiftUI

class MapView: UIView {
    
    private var vm = MapviewModel()
    let mkMapView = MKMapView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
        layout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        mkMapView.region = vm.region()
        addPins()

    }
    
    private func layout() {
        addSubview(mkMapView)
        
        mkMapView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            mkMapView.topAnchor.constraint(equalTo: topAnchor),
            mkMapView.bottomAnchor.constraint(equalTo: bottomAnchor),
            mkMapView.leadingAnchor.constraint(equalTo: leadingAnchor),
            mkMapView.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
    }
    
    func addPins() {
        let userLocation = MKPointAnnotation()
        userLocation.title = "User"
        userLocation.coordinate = vm.region().center
        
        mkMapView.addAnnotation(userLocation)
        
    }
}
