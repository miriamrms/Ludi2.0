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
    var focusedActivityName: String? // <-- Aqui definimos corretamente!

    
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
        ActivitiesManager.shared.places.forEach { place in
            let pin = MapPin(place: place)
            mapView.addAnnotation(pin)
        }
        
        if let name = focusedActivityName {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    self.focusOnPin(named: name)
                }
            }
    }
    
    private func focusOnPin(named name: String) {
            for annotation in mapView.annotations {
                if annotation.title == name {
                    mapView.selectAnnotation(annotation, animated: true)
                    let region = MKCoordinateRegion(center: annotation.coordinate, latitudinalMeters: 500, longitudinalMeters: 500)
                    mapView.setRegion(region, animated: true)
                    break
                }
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
    
    private func presentDetailSheet(for place: Place) {
        let detailVC = PlaceDetailViewController()
        detailVC.place = place
        
        detailVC.view.backgroundColor = .greenLight2
        
        if let sheet = detailVC.sheetPresentationController {
                // identificador unico para a altura pequena da sheet
                let smallId = UISheetPresentationController.Detent.Identifier("small")

                // fixa uma altura da sheet pra iniciar
            let smallDetent = UISheetPresentationController.Detent.custom(identifier: smallId) { context in
              return context.maximumDetentValue * 0.23
            }

                sheet.detents = [
                    smallDetent,
                    .medium()
                ]

                // pra sheet “começar no detent small
                sheet.selectedDetentIdentifier = smallId

                sheet.prefersGrabberVisible = true
                sheet.preferredCornerRadius = 16
            }

            present(detailVC, animated: true)
        }
}

extension ExploreViewController: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//        print("to aqui")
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
        
        if let customPin = annotation as? MapPin,
           let image = customPin.image {
            annotationView?.image = image
            
            let pinWidth:  CGFloat = 60
            let pinHeight: CGFloat = 70
            
            // entender como funciona
            annotationView?.frame = CGRect(x: 0, y: 0,
                                           width: pinWidth,
                                           height: pinHeight)
            annotationView?.centerOffset = CGPoint(x: 0,
                                                   y: -pinHeight/2)
        }
        
        return annotationView
    }
    
    func mapView(_ mapView: MKMapView,
                 didSelect view: MKAnnotationView) {
        // ignora seleção do usuário (a bolinha azul)
        guard let pin = view.annotation as? MapPin else { return }
        // sheet
        presentDetailSheet(for: pin.place)
        // deseleciona para permitir que clique novamente
        mapView.deselectAnnotation(pin, animated: false)
    }
}

#Preview {
    ExploreViewController()
}
