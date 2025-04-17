//
//  Places.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation
import MapKit

class Place{
    var name: String
    var description: String
    var pinImage: String
    var placeImage: String
    var activities: [Activity]
    var coordinates: CLLocationCoordinate2D
    var pinUIImage: UIImage? {
        return UIImage(named: pinImage)
    }
  
    init(name: String, description: String, pinImage: String, placeImage: String, activities: [Activity], coordinates: CLLocationCoordinate2D) {
        self.name = name
        self.description = description
        self.pinImage = pinImage
        self.placeImage = placeImage
        self.activities = activities
        self.coordinates = coordinates
    }
    
}
