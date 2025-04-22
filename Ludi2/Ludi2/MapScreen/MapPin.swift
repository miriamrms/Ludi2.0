//
//  MapPin.swift
//  Ludi2
//
//  Created by Lívia Trindade on 16/04/25.
//

import MapKit
import UIKit

class MapPin: NSObject, MKAnnotation {
    let place: Place
    
    var title: String? { place.name }
    var coordinate: CLLocationCoordinate2D { place.coordinates }
    let image: UIImage?

    init(place: Place) {
        self.place = place
               self.image = UIImage(named: place.pinImage)
               super.init()
    }
}
