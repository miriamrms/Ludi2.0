//
//  LocationManager.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 14/04/25.
//

import CoreLocation

class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    var locationHandler: ((CLLocation) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        locationHandler?(location)
        manager.stopUpdatingLocation()
    }
}
