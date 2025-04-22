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
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "GreenDark1")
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
    
    @objc private func openAddVisitSheet() {
        let addVisitVC = AddVisitViewController()
        addVisitVC.modalPresentationStyle = .pageSheet
        if let sheet = addVisitVC.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
        }
        present(addVisitVC, animated: true, completion: nil)
    }
    
    @objc private func openFood() {
        let vc = FoodViewController()
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func openHygiene() {
        let vc = HygieneViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    private lazy var nextVisitLabel: UIStackView = createNextVisitHeader()
    
    private let addVisitButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 21, weight: .bold)
        let image = UIImage(systemName: "plus", withConfiguration: config)
        button.setImage(image, for: .normal)
        button.tintColor = UIColor(named: "GreenDark2")
        button.addTarget(self, action: #selector(openAddVisitSheet), for: .touchUpInside)
        return button
    }()
    
    private func nextVisitHeader() -> UIStackView {
        let label = UILabel()
        label.text = "Próximas visitas"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textColor = UIColor(named: "GreenDark2")
        
        let stack = UIStackView(arrangedSubviews: [label, addVisitButton])
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        stack.spacing = 8
        
        return stack
    }
    
    private func createNextVisitHeader() -> UIStackView {
        let label = UILabel()
        label.text = "Próximas visitas"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textColor = UIColor(named: "GreenDark2")
        
        let stack = UIStackView(arrangedSubviews: [label, addVisitButton])
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        stack.spacing = 8
        
        return stack
    }
    
    private let nextVisitStack: UIView = {
        let container = UIView()
        container.backgroundColor = UIColor(named: "GreenLight1")
        container.layer.cornerRadius = 20
        container.layer.masksToBounds = true
        
        let titleLabel = UILabel()
        titleLabel.text = "Agende sua primeira visita"
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        titleLabel.textColor = UIColor(named: "GreenDark1")
        titleLabel.textAlignment = .center
        
        container.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])
        
        return container
    }()
    
    private func createTipButton(title: String, imageName: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = UIColor(named: "GreenLight1")
        button.layer.cornerRadius = 16
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 131).isActive = true
        
        let imageView = UIImageView(image: UIImage(systemName: imageName))
        imageView.tintColor = UIColor(named: "GreenDark2")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = UIColor(named: "GreenDark2")
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2

        let stack = UIStackView(arrangedSubviews: [imageView, titleLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        button.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: button.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: button.centerYAnchor)
        ])

        button.addTarget(self, action: action, for: .touchUpInside)
        
        return button
    }
    
    private let tipsLabel: UILabel = {
        let label = UILabel()
            label.text = "Dicas para uma visita tranquila"
            label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
            label.textColor = UIColor(named: "GreenDark2")
            return label
        }()
    
    private lazy var tipsStack: UIView = {
        let container = UIView()
        container.backgroundColor = UIColor(named: "White")
        container.layer.cornerRadius = 20
        container.layer.masksToBounds = true

        let foodButton = createTipButton(title: "Alimentação", imageName: "doc.text", action: #selector(openFood))
        foodButton.backgroundColor = UIColor(named: "YellowLight2")
        let hygieneButton = createTipButton(title: "Higiene", imageName: "checkmark.shield", action: #selector(openHygiene))
        hygieneButton.backgroundColor = UIColor(named: "BlueDark1")

        let buttonStack = UIStackView(arrangedSubviews: [foodButton, hygieneButton])
        buttonStack.axis = .horizontal
        buttonStack.spacing = 20
        buttonStack.distribution = .fillEqually
        buttonStack.alignment = .center
        

        container.addSubview(buttonStack)
        buttonStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            buttonStack.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            buttonStack.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])

        return container
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "GreenLight2")
        setupUI()
        
        let storedName = UserDefaults.standard.string(forKey: "userName") ?? ""
        greetingLabel.text = storedName.isEmpty ? "Olá!" : "Olá, \(storedName.capitalized)"
        greetingLabel.accessibilityLabel = greetingLabel.text
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestLocation()
        
        dateText = getFormattedShortDate()
        
        
    }
    
    private func setupUI() {
        view.addSubview(greetingLabel)
        view.addSubview(infoLabel)
        view.addSubview(textLabel)
        view.addSubview(nextVisitLabel)
        view.addSubview(nextVisitStack)
        view.addSubview(tipsLabel)
        view.addSubview(tipsStack)
        
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        infoLabel.translatesAutoresizingMaskIntoConstraints = false
        nextVisitStack.translatesAutoresizingMaskIntoConstraints = false
        nextVisitLabel.translatesAutoresizingMaskIntoConstraints = false
        tipsLabel.translatesAutoresizingMaskIntoConstraints = false
        tipsStack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            greetingLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            greetingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            textLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant:75),
            textLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            infoLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 120),
            infoLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            nextVisitLabel.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 30),
            nextVisitLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nextVisitLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            
            nextVisitStack.topAnchor.constraint(equalTo: nextVisitLabel.bottomAnchor, constant: 30),
            nextVisitStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            nextVisitStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            nextVisitStack.heightAnchor.constraint(equalToConstant: 130),
            
            tipsLabel.topAnchor.constraint(equalTo: nextVisitStack.bottomAnchor, constant: 30),
            tipsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tipsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            tipsStack.topAnchor.constraint(equalTo: tipsLabel.bottomAnchor, constant: 12),
            tipsStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tipsStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tipsStack.heightAnchor.constraint(equalToConstant: 172),
            
        ])
    }
    
    @objc func openAddVisit() {
        let addVC = AddVisitViewController()
        addVC.modalPresentationStyle = .fullScreen

        // Passa os dados da tela atual para a nova tela
        addVC.locationText = self.locationText
        addVC.dateText = self.dateText
        addVC.temperatureText = self.temperatureText

        present(addVC, animated: true)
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


