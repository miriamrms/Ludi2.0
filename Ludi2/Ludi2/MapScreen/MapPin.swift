//
//  MapPin.swift
//  Ludi2
//
//  Created by Lívia Trindade on 16/04/25.
//

import MapKit
import UIKit

class MapPin: NSObject, MKAnnotation {
    let title: String?
    let coordinate: CLLocationCoordinate2D
    let image: UIImage?

    init(title: String?, coordinate: CLLocationCoordinate2D, imageName: String) {
        self.title = title
        self.coordinate = coordinate
        self.image = UIImage(named: imageName)
        super.init()
    }
}
