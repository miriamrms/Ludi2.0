//
//  ExploreViewControler.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 10/04/25.
//

import UIKit
import MapKit

class ExploreViewController: UIViewController {
    
    var locationManager: CLLocationManager = CLLocationManager()
    
    lazy var mapView: MKMapView = {
        let map = MKMapView()
        map.showsUserLocation = true
        map.translatesAutoresizingMaskIntoConstraints = false
        return map
    }()
    
    // adicionar search depois (utilizar uisearchcontroller)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Mapa"
        
        // inicia location manager
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestAlwaysAuthorization()
        locationManager.requestLocation()
        
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(mapView)
        
        //constraints to mapview
        NSLayoutConstraint.activate([
                   mapView.topAnchor.constraint(equalTo: view.topAnchor),
                   mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                   mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                   mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
               ])
    }
    
    private func checkLocationAuthorization() {
        guard let location = locationManager.location else { return }
        
        switch locationManager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            
            // loc do parque da jaqueira
            let parkCoordinate = CLLocationCoordinate2D(latitude: -8.036922, longitude: -34.904772)
            
            // centraliza o local que eu defini no parkCoordinate
                let region = MKCoordinateRegion(center: parkCoordinate, latitudinalMeters: 750, longitudinalMeters: 750)
            
            // vai pro local indicado quando abre o mapa
                mapView.setRegion(region, animated: true)
        case .denied:
            print("Location services has been denied.")
        case .notDetermined, .restricted:
            print("Location can not be determined or restricted.")
        @unknown default:
            print("Unknown error. Unable to get location")
        }
    }
}

extension ExploreViewController: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        print("to aqui")
        checkLocationAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        checkLocationAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print(error)
    }
}

#Preview {
    ExploreViewController()
}

class VisitViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
        title = "Sua Visita"
    }
}

class ProfileViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .green
        title = "Perfil"
    }
}
