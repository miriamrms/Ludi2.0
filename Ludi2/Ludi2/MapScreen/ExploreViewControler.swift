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
        map.delegate = self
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
        addPlacePins()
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
    private func addPlacePins() {
           // itera no array de Place do seu ActivitiesManager
           ActivitiesManager.shared.places.forEach { place in
               let pin = MapPin(
                   title: place.name,
                   coordinate: place.coordinates,
                   imageName: place.pinImage
               )
               mapView.addAnnotation(pin)
           }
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

extension ExploreViewController: MKMapViewDelegate {

    func mapView(_ mapView: MKMapView,
                 viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        // deixa o pin azul do usuário intacto
        guard !(annotation is MKUserLocation) else { return nil }

        let reuseId = "CustomPin"
        var annotationView = mapView.dequeueReusableAnnotationView(
            withIdentifier: reuseId)

        if annotationView == nil {
            annotationView = MKAnnotationView(
                annotation: annotation,
                reuseIdentifier: reuseId)
            annotationView?.canShowCallout = true
            annotationView?.contentMode = .scaleAspectFit
        } else {
            annotationView?.annotation = annotation
        }

        // aplica a imagem do nosso MapPin
        if let customPin = annotation as? MapPin,
           let image = customPin.image {
                   annotationView?.image = image

                   // define o tamanho exato que você quer:
                   let pinWidth:  CGFloat = 60
                   let pinHeight: CGFloat = 70

                   // opçã o 1: ajustar o frame
                   annotationView?.frame = CGRect(x: 0, y: 0,
                                                  width: pinWidth,
                                                  height: pinHeight)

                   // ou, alternativamente, ajustar só o bounds:
                   // annotationView?.bounds = CGRect(origin: .zero,
                   //                                size: CGSize(width: pinWidth,
                   //                                             height: pinHeight))

                   // reposiciona o “pé” do pin no ponto geográfico:
                   annotationView?.centerOffset = CGPoint(x: 0,
                                                          y: -pinHeight/2)
               }

        return annotationView
    }
}

#Preview {
    ExploreViewController()
}
