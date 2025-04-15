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

    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.text = "Olá"
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.text = "Buscando temperatura..."
        label.font = UIFont.systemFont(ofSize: 24, weight: .medium)
        label.textAlignment = .center
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()

        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestLocation()
    }

    private func setupUI() {
        view.addSubview(greetingLabel)
        view.addSubview(temperatureLabel)

        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        temperatureLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            greetingLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            greetingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            temperatureLabel.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 20),
            temperatureLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func fetchWeather(for location: CLLocation) {
        Task {
            do {
                let weather = try await weatherService.weather(for: location)
                let temperature = weather.currentWeather.temperature

                DispatchQueue.main.async {
                    self.temperatureLabel.text = "Temperatura: \(temperature.formatted(.measurement(width: .abbreviated)))"
                }
            } catch {
                DispatchQueue.main.async {
                    self.temperatureLabel.text = "Erro ao obter clima"
                }
                print("Erro ao buscar clima:", error)
            }
        }
    }
}

extension VisitScreenViewController: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        fetchWeather(for: location)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Erro de localização:", error)
        temperatureLabel.text = "Erro ao obter localização"
    }
}

#Preview {
    VisitScreenViewController()
}
