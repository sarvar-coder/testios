//
//  TaxiType.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import UIKit

enum TaxiType: String, CaseIterable {
    case economic = "Ekonom"
    case comfort = "Komfort"
    case business = "Biznes"
}

struct TaxiTypeModel {
    let title: String
    let icon: UIImage
    let peopleQuantity: Int
    let price: Double
    let duration: Double
    let cars: String
    let type: TaxiType
}
