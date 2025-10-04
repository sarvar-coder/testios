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
        self.view = mapView
    }
    
    func configure() {
        
    }
    
    func layout() {
        
    }
}

