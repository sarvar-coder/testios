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
    
    static let annotationIdentifier = "custom"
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
        mkMapView.delegate = self
        addPins()
        vm.drawRoute(from: vm.startLocation, to: vm.endLocation, mapView: self.mkMapView)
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
        let startLocation = MKPointAnnotation()
        startLocation.title = "Start"
        startLocation.coordinate = vm.startLocation
        
        mkMapView.addAnnotation(startLocation)
        
        let endLocation = MKPointAnnotation()
        endLocation.title = "Finish"
        endLocation.coordinate = vm.endLocation
        
        mkMapView.addAnnotation(endLocation)
        
//        let userLocation = MKPointAnnotation()
//        userLocation.title = "User"
//        userLocation.coordinate = vm.region().center
        
//        mkMapView.addAnnotation(userLocation)
    }
}


extension MapView: MKMapViewDelegate {
    
    func mapView(_ mapView: MKMapView, viewFor annotation: any MKAnnotation) -> MKAnnotationView? {
        
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: MapView.annotationIdentifier)
        
        if annotationView == nil {
            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: MapView.annotationIdentifier)
        } else {
            annotationView?.annotation = annotation
        }
        
        switch annotation.title {
//        case "User":
//            annotationView?.image = ImageManager.user
        case "Start":
            annotationView?.image = ImageManager.startPin
        case "Finish":
            annotationView?.image = ImageManager.endPin
        default: break
        }
        
        
        return annotationView
    }
}
