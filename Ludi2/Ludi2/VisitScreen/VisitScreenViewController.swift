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
    private let visitViewModel = VisitViewModel()
    private let cardColors: [UIColor] = [.systemBlue, .systemRed, .systemPink, .systemOrange]

    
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
            sheet.detents = [.large(), .large()]
            sheet.prefersGrabberVisible = true
        }
        present(addVisitVC, animated: true, completion: nil)
    }
    
    @objc private func openFood() {
        let vc = TipsViewController(type: .food)
        navigationItem.backButtonDisplayMode = .minimal
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func openHygiene() {
        let vc = TipsViewController(type: .hygiene)
        navigationItem.backButtonDisplayMode = .minimal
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        visitViewModel.fetchVisits()
        renderVisitCards()
    }
    
    private func renderVisitCards() {
        // Limpa os subviews antigos
        nextVisitStack.subviews.forEach { $0.removeFromSuperview() }

        if visitViewModel.numberOfVisits() == 0 {
            let label = UILabel()
            label.text = "Você ainda não tem visitas agendadas"
            label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
            label.textAlignment = .center
            label.textColor = UIColor(named: "GreenDark1")
            nextVisitStack.addSubview(label)
            label.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: nextVisitStack.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: nextVisitStack.centerYAnchor)
            ])
        } else {
            let stack = UIStackView()
            stack.axis = .horizontal
            stack.spacing = 12
            stack.alignment = .center
            stack.distribution = .equalSpacing
            stack.translatesAutoresizingMaskIntoConstraints = false

            let visitCount = min(4, visitViewModel.numberOfVisits())
            let now = Date()

            for index in 0..<visitCount {
                if let (day, date, month) = visitViewModel.formattedVisitAbbreviated(at: index),
                   let visit = visitViewModel.visit(at: index),
                   let visitDate = visit.date {
                    let isPast = visitDate < Calendar.current.startOfDay(for: now)
                    let color: UIColor = isPast ? .systemGray : cardColors[index % cardColors.count]
                    let card = makeVisitCard(day: day, date: date, month: month, color: color, index: index)
                    stack.addArrangedSubview(card)
                }
            }

            nextVisitStack.addSubview(stack)
            NSLayoutConstraint.activate([
                stack.centerXAnchor.constraint(equalTo: nextVisitStack.centerXAnchor),
                stack.centerYAnchor.constraint(equalTo: nextVisitStack.centerYAnchor)
            ])
        }
    }

    private func makeVisitCard(day: String, date: String, month: String, color: UIColor, index: Int) -> UIView {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = color
        card.layer.cornerRadius = 12
        card.layer.masksToBounds = true
        // Labels
        let dayLabel = UILabel()
        dayLabel.text = day
        dayLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        dayLabel.textColor = .white
        dayLabel.translatesAutoresizingMaskIntoConstraints = false
        let dateLabel = UILabel()
        dateLabel.text = date
        dateLabel.font = UIFont.boldSystemFont(ofSize: 22)
        dateLabel.textColor = .white
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        let monthLabel = UILabel()
        monthLabel.text = month
        monthLabel.font = UIFont.systemFont(ofSize: 13)
        monthLabel.textColor = .white
        monthLabel.translatesAutoresizingMaskIntoConstraints = false
        // Add to card
        card.addSubview(dayLabel)
        card.addSubview(dateLabel)
        card.addSubview(monthLabel)
        NSLayoutConstraint.activate([
          card.widthAnchor.constraint(equalToConstant: 73),
          card.heightAnchor.constraint(equalToConstant: 92),
          dateLabel.centerYAnchor.constraint(equalTo: card.centerYAnchor),
          dateLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor),
          dayLabel.bottomAnchor.constraint(equalTo: dateLabel.topAnchor, constant: -6),
          dayLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor),
          monthLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 6),
          monthLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor)
        ])
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(visitCardTapped(_:)))
          card.addGestureRecognizer(tapGesture)
          card.isUserInteractionEnabled = true
          card.tag = index
        return card
      }
      @objc private func visitCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let cardView = gesture.view else { return }
        let index = cardView.tag
        guard let visit = visitViewModel.visit(at: index) else { return }
        let editVC = EditVisitViewController()
        editVC.visit = visit // :marca_de_verificação_branca: Passe a visita para a próxima tela
        navigationController?.pushViewController(editVC, animated: true)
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
    
    private func createTipButton(title: String, imageName: String, isSystemImage: Bool = true, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = UIColor(named: "GreenLight1")
        button.layer.cornerRadius = 16
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 131).isActive = true

        let image = isSystemImage ? UIImage(systemName: imageName) : UIImage(named: imageName)
        let imageView = UIImageView(image: image)
        imageView.tintColor = UIColor(named: "GreenDark2")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.heightAnchor.constraint(equalToConstant: 70).isActive = true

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
           container.layer.shadowColor = UIColor.black.cgColor
           container.layer.shadowOffset = CGSize(width: 0, height: 4)
           container.layer.shadowOpacity = 0.1
           container.layer.shadowRadius = 6

        let foodButton = createTipButton(title: "Alimentação", imageName: "Fruits", isSystemImage: false, action: #selector(openFood))
        foodButton.backgroundColor = UIColor(named: "YellowLight2")
        let hygieneButton = createTipButton(title: "Higiene", imageName: "Higiene", isSystemImage: false, action: #selector(openHygiene))
        hygieneButton.backgroundColor = UIColor(named: "BlueMid")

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
            greetingLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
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


