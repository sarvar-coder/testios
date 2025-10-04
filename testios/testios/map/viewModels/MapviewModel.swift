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
    
    init() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func region() -> MKCoordinateRegion {
        var location: CLLocation?
        locationManager.$lastSeenLocation.sink { newLocation in
            location = newLocation
        }
        .store(in: &cancellables)
        let region = MKCoordinateRegion(center: location?.coordinate ?? locationTashkent,
                                        span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5))
        
        return region
    }
    
    deinit {
        cancellables.forEach { $0.cancel() }
    }
}
