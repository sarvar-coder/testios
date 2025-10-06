//
//  TaxiTypeViewModel.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation

class TaxiTypeViewModel {
    
    let firstCard = TaxiTypeModel(title: "Start",
                                  icon: ImageManager.userIcon!,
                                  peopleQuantity: 4,
                                  price: 0.0,
                                  duration: 0.0,
                                  cars: "Spark, Cobalt", type: .economic
    )
    let secondCard =  TaxiTypeModel(title: "Damas",
                                    icon: ImageManager.userIcon!,
                                    peopleQuantity: 6,
                                    price: 0.0,
                                    duration: 0.0,
                                    cars: "Damas", type: .economic
    )
    let thirdCard =  TaxiTypeModel(title: "WeDrive L",
                                   icon: ImageManager.userIcon!,
                                   peopleQuantity: 4,
                                   price: 0.0,
                                   duration: 0.0,
                                   cars: "Spark, Cobalt", type: .comfort
    )
    
    let fourthCard = TaxiTypeModel(title: "WeDrive XL",
                                   icon: ImageManager.userIcon!,
                                   peopleQuantity: 4,
                                   price: 0.0,
                                   duration: 0.0,
                                   cars: "Spark, Cobalt", type: .business
    )
}
