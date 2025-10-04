//
//  LocationManager.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 03/10/25.
//

import Foundation
import CoreLocation

final class LocationManager: NSObject, ObservableObject {
    
    @Published var lastSeenLocation: CLLocation?
    var locationDisabled = false
    
    private let locationManager: CLLocationManager
    
    override init() {
        self.locationManager = CLLocationManager()
        super.init()
        
        locationManager.delegate = self

    }
    
    func requestLocation() {
        locationManager.requestLocation()
    }
    
    func startUpdatingLocation() {
        locationManager.startUpdatingLocation()
    }
    
    func requestWhenInUseAuthorization() {
        locationManager.requestWhenInUseAuthorization()
    }
}

// MARK: - Location status

extension LocationManager: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined, .restricted, .denied:
            locationDisabled = true
        case .authorizedAlways, .authorizedWhenInUse, .authorized:
            requestLocation()
            startUpdatingLocation()
            locationDisabled = false
        @unknown default:
            fatalError("Unknown error.")
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        lastSeenLocation = location
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        debugPrint("Location retrieving failed due to: ", error.localizedDescription)
    }
}
