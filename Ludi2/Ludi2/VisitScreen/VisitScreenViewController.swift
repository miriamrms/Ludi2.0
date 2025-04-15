//
//  VisitScreenViewController.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 14/04/25.
//

import UIKit
import CoreLocation
import WeatherKit

class VisitScreenViewController: UIViewController {
    
    private let locationManager = CLLocationManager()
    private let weatherService = WeatherService()
    
    private var locationText: String?
    private var dateText: String?
    private var temperatureText: String?
    
    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.text = "Olá!"
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "GreenDark2")
        return label
    }()
    
    private let textLabel: UILabel = {
        let label = UILabel()
        label.text = "Vamos organizar sua visita?"
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "GreenDark2")
        return label
    }()
    
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.text = "Carregando..."
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textAlignment = .center
        label.textColor = UIColor(named: "GreenDark2")
        label.numberOfLines = 1
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "GreenLight1")
        setupUI()
        
        let storedName = UserDefaults.standard.string(forKey: "userName") ?? ""
        greetingLabel.text = storedName.isEmpty ? "Olá!" : "Olá, \(storedName.capitalized)"
        greetingLabel.accessibilityLabel = greetingLabel.text
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestLocation()
        
        dateText = getFormattedShortDate() //
    }
    
    private func setupUI() {
        view.addSubview(greetingLabel)
        view.addSubview(infoLabel)
        
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        infoLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            greetingLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            greetingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            infoLabel.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 20),
            infoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    private func fetchWeather(for location: CLLocation) {
        Task {
            do {
                let weather = try await weatherService.weather(for: location)
                let temperature = weather.currentWeather.temperature
                
                let formatter = MeasurementFormatter()
                formatter.unitOptions = .providedUnit
                formatter.numberFormatter.maximumFractionDigits = 0
                formatter.numberFormatter.minimumFractionDigits = 0
                
                let temperatureString = formatter.string(from: temperature)
                
                self.temperatureText = temperatureString
                self.updateInfoLabel()
                
            } catch {
                DispatchQueue.main.async {
                    self.infoLabel.text = "Erro ao obter clima"
                }
                print("Erro ao buscar clima:", error)
            }
        }
    }
    
    func getLocationName(from location: CLLocation) {
        let geocoder = CLGeocoder()
        geocoder.reverseGeocodeLocation(location) { placemarks, error in
            if let placemark = placemarks?.first {
                let city = placemark.locality ?? ""
                let state = placemark.administrativeArea ?? ""
                let locationName = "\(city), \(state)"
                
                self.locationText = locationName
                self.updateInfoLabel()
            }
        }
    }
    
    func getFormattedShortDate() -> String {
        let date = Date()
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.dateFormat = "dd/MM"
        
        return formatter.string(from: date)
    }
    
    private func updateInfoLabel() {
        if let loc = locationText, let date = dateText, let temp = temperatureText {
            infoLabel.text = "\(loc) \(date) | \(temp)"
            infoLabel.textColor = UIColor(named: "GreenDark2")
        }
    }
}

extension VisitScreenViewController: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        fetchWeather(for: location)
        getLocationName(from: location)
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Erro de localização:", error)
        infoLabel.text = "Erro ao obter localização"
        infoLabel.textColor = UIColor(named: "GreenDark2")
    }
}

#Preview {
    VisitScreenViewController()
}


