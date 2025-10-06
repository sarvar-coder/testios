//
//  Detents+Ext.swift
//  testios
//
//  Created by Sarvar Boltaboyev on 05/10/25.
//

import Foundation
import UIKit

extension UISheetPresentationController.Detent {
   static var small = UISheetPresentationController.Detent.custom(identifier: UISheetPresentationController.Detent.Identifier("small")) { context in
        return context.maximumDetentValue * 0.34
    }
    
    static var medium = UISheetPresentationController.Detent.custom { context in
         return context.maximumDetentValue * 0.475
     }
    
    static var large = UISheetPresentationController.Detent.custom { context in
         return context.maximumDetentValue * 0.775
     }
}
