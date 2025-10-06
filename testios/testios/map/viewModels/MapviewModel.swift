//
//  MapviewModel.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 03/10/25.
//

import Foundation
import Combine
import MapKit
import CoreLocation
import SwiftUI

class MapviewModel: ObservableObject {
    
    private var locationManager = LocationManager()
    private var cancellables: Set<AnyCancellable> = []
    private let locationTashkent = CLLocationCoordinate2D(latitude: 41.2213, longitude: 69.8597)
    let startLocation = CLLocationCoordinate2D(
        latitude: 41.3324838,
        longitude: 69.2778768
    )
    let endLocation = CLLocationCoordinate2D(
        latitude: 41.3239985,
        longitude: 69.2833858
    )
    
    init() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func region() -> MKCoordinateRegion {
        var location: CLLocation?
        locationManager.$lastSeenLocation.sink { newLocation in
            location = newLocation
        }
        .store(in: &cancellables)
        let region = MKCoordinateRegion(center: locationTashkent,
                                        span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5))
        
        return region
    }
    
    func drawRoute(from startLocation: CLLocationCoordinate2D, to endLocation: CLLocationCoordinate2D, mapView: MKMapView) {
        let sourcePlacemark = MKPlacemark(coordinate: startLocation)
        let destinationPlacemark = MKPlacemark(coordinate: endLocation)
        
        let sourceItem = MKMapItem(placemark: sourcePlacemark)
        let destinationItem = MKMapItem(placemark: destinationPlacemark)
        
        let request = MKDirections.Request()
        request.source = sourceItem
        request.destination = destinationItem
        request.transportType = .automobile
        let directions = MKDirections(request: request)
        
        directions.calculate { [weak self] (response, error) in
            guard let self = self, let response = response, error == nil else {
                if let error = error {
                    print("Error calculating route: \(error.localizedDescription)")
                }
                return
            }
            guard let route = response.routes.first else { return }
            
            mapView.addOverlay(route.polyline, level: .aboveRoads)
            
            let customEdgePadding: UIEdgeInsets = UIEdgeInsets(top: 50, left: 50, bottom: 50, right: 50)
            mapView.setVisibleMapRect(route.polyline.boundingMapRect, edgePadding: customEdgePadding, animated: true)
        }
    }
    
    deinit {
        cancellables.forEach { $0.cancel() }
    }
}
