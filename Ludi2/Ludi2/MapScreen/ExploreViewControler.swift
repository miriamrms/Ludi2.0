//
//  ExploreViewControler.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 10/04/25.
//

import UIKit
import MapKit

class ExploreViewController: UIViewController, UISearchResultsUpdating, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    let exploreViewModel = ExploreViewModel()
    
    var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.backgroundColor = .clear
        cv.register(FilterCells.self, forCellWithReuseIdentifier: FilterCells.identifier)
        cv.register(TypeCell.self, forCellWithReuseIdentifier: TypeCell.identifier)
        cv.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
        return cv
    }()
    
    lazy var mapView: MKMapView = {
        let map = MKMapView()
        map.delegate = self
        map.showsUserLocation = true
        map.translatesAutoresizingMaskIntoConstraints = false
        return map
    }()
    
    private let headerView: UIView = {
        let hdr = UIView()
        hdr.backgroundColor = .green2
        hdr.translatesAutoresizingMaskIntoConstraints = false
        hdr.layer.cornerRadius = 20
        hdr.layer.masksToBounds = false
        hdr.layer.shadowColor = UIColor.black.cgColor
        hdr.layer.shadowOpacity = 0.2  // ajuste entre 0 e 1
        hdr.layer.shadowOffset = CGSize(width: 0, height: 2)
        hdr.layer.shadowRadius = 12
        return hdr
    }()
    
    private let filterButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.title = "Filtrar"
        config.image = UIImage(systemName: "chevron.right")
        
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var titlefilter = incoming
            
            let baseDesc = UIFontDescriptor
                .preferredFontDescriptor(withTextStyle: .body)
            let roundedDesc = baseDesc.withDesign(.rounded) ?? baseDesc
            let traits: [UIFontDescriptor.TraitKey: Any] = [
                .weight: UIFont.Weight.medium
            ]
            let descWithWeight = roundedDesc.addingAttributes([
                UIFontDescriptor.AttributeName.traits: traits
            ])
            titlefilter.font = UIFont(descriptor: descWithWeight, size: 17)
            return titlefilter
        }
        
        config.background.backgroundColor = .green1
        config.imagePadding = 8
        config.imagePlacement = .trailing
        config.background.strokeColor = .green3
        config.background.strokeWidth = 1
        config.baseForegroundColor = .green5
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(
            top: 0, leading: 12,
            bottom: 0, trailing: 12
        )
        
        let btn = UIButton(configuration: config, primaryAction: nil)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    var locationManager: CLLocationManager = CLLocationManager()
    var focusedActivityName: String?
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Mapa"
        
        let resultsVC = SearchResultsViewController()
        resultsVC.didSelectPlace = { [weak self] place in
          guard let self = self else { return }
          // fecha a busca
          self.navigationItem.searchController?.isActive = false
          // foca no pino
          self.focusOnPin(named: place.name)
        }

        let searchController = UISearchController(searchResultsController: resultsVC)
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = true
        searchController.searchBar.placeholder = "Busque por locais"
        navigationItem.searchController = searchController
        // fazer com que a search bar fique nos limites da view
        definesPresentationContext = true
        
        // Deixa a nav bar translúcida para sobrepor a headerView
        navigationController?.navigationBar.isTranslucent = true
        
        // inicia location manager
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestAlwaysAuthorization()
        locationManager.requestLocation()
        
        setupUI()
        addPlacePins()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        collectionView.reloadData()
        mapView.removeAnnotations(mapView.annotations)
        addPlacePins()
    }

    private func setupUI() {
        
        view.addSubview(mapView)
        //constraints da mapview
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        // constraints da header
        view.addSubview(headerView)
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 210)
        ])
        // deixar a header na frente do mapa
        view.bringSubviewToFront(headerView)
        
        //constraints do botao de filtrar
        headerView.addSubview(collectionView)
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(
                equalTo: headerView.safeAreaLayoutGuide.topAnchor,
                constant: 3
            ),
            collectionView.leadingAnchor.constraint(
                equalTo: headerView.leadingAnchor,
                constant: 16
            ),
            collectionView.trailingAnchor.constraint(
                equalTo: headerView.trailingAnchor,
                constant: 16
            ),
            collectionView.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        //collectionView
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    //MARK: Functions to Filter
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if exploreViewModel.filterTypes.isEmpty {
            return 1
        }
        return exploreViewModel.filterTypes.count + 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        
        if exploreViewModel.filterTypes.isEmpty {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FilterCells.identifier , for: indexPath) as? FilterCells  else{
                fatalError("The table View could not dequeue a Custom CELL.")
            }
            cell.configure(with: "Filtrar")
            cell.accessibilityLabel = "Botão de Filtrar"
            return cell
        }
        
        else{
            
            if indexPath.row >= self.exploreViewModel.filterTypes.count{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FilterCells.identifier , for: indexPath) as? FilterCells  else{
                    fatalError("The table View could not dequeue a Custom CELL.")
                }
                cell.configure(with: "Mais")
                cell.accessibilityLabel = "Botão: Ver mais filtros"
                return cell
            }
            
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TypeCell.identifier , for: indexPath) as? TypeCell  else{
                fatalError("The table View could not dequeue a Custom CELL.")
            }
            let textLabel = exploreViewModel.filterTypes[indexPath.item].rawValue
            cell.configure(with: textLabel, and: "Orange2")
            cell.accessibilityLabel = "Botão de \(textLabel)"
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if exploreViewModel.filterTypes.isEmpty {
            return CGSize(width: 120, height: 44)
        }
        
        else if indexPath.row >= self.exploreViewModel.filterTypes.count{
            return CGSize(width: 120, height: 44)
        }
        let text = exploreViewModel.filterTypes[indexPath.item].rawValue
        let label = UILabel()
        label.font = .rounded(ofSize: 17, weight: .medium)
        label.text = text
        label.sizeToFit()
        
        let padding: CGFloat = 32 // 16 left + 16 right, ajuste se quiser
        let width = label.frame.width + padding
        
        return CGSize(width: width, height: 44)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let filterOptionsVC = FilterOptionsViewController()
        filterOptionsVC.parentViewModel = self.exploreViewModel
        if exploreViewModel.filterTypes.isEmpty{
            navigationItem.backButtonDisplayMode = .minimal
            navigationController?.pushViewController(filterOptionsVC, animated: true)
        }
        else if indexPath.row >= self.exploreViewModel.filterTypes.count{
            navigationItem.backButtonDisplayMode = .minimal
            navigationController?.pushViewController(filterOptionsVC, animated: true)
        }
        else{
            exploreViewModel.filterTypes.remove(at: indexPath.row)
            collectionView.reloadData()
            mapView.removeAnnotations(mapView.annotations)
            addPlacePins()
        }
        
    }
    
    //MARK: Functions to add Pins
    private func addPlacePins() {
        
        
        ActivitiesManager.shared.places.forEach { place in
            if exploreViewModel.filterTypes.isEmpty{
                let pin = MapPin(place: place)
                mapView.addAnnotation(pin)
            }
            else{
                for activity in place.activities {
                    if activity.types.contains(where: {exploreViewModel.filterTypes.contains($0)}){
                        let pin = MapPin(place: place)
                        mapView.addAnnotation(pin)
                    }
                }
            }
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
        // mudei a forma que tava escrito aqui pq tava dando attention
        guard locationManager.location != nil else { return }
        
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
        
        detailVC.view.backgroundColor = .green2
        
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
    
    // nao ta sendo usada no momento, mas vai servir para ir atualizando os resultados enquanto o usuario pesquisa
    func updateSearchResults(for searchController: UISearchController) {
      guard let query = searchController.searchBar.text?.lowercased(),
            let resultsVC = searchController.searchResultsController as? SearchResultsViewController
      else { return }

      if query.isEmpty {
        resultsVC.filteredPlaces = ActivitiesManager.shared.places
      } else {
        resultsVC.filteredPlaces = ActivitiesManager.shared.places.filter {
          $0.name.lowercased().contains(query)
        }
      }
      resultsVC.tableView.reloadData()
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


//
