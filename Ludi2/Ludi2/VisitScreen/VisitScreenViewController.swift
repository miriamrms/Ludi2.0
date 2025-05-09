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
    private let cardColors: [UIColor] = [
        UIColor(named: "Blue3") ?? .systemBlue,
        UIColor(named: "Yellow2") ?? .systemYellow,
        UIColor(named: "Red2") ?? .systemRed,
        UIColor(named: "Orange3") ?? .systemOrange
    ]
    private let stackView = UIStackView()
    private let RushImage = UIImageView()
    var dayButtons: [UIButton] = []
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    private let greetingLabel: UILabel = {
        let label = UILabel()
        label.text = "Olá!"
        label.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green5")
        return label
    }()
    
    private let textLabel: UILabel = {
        let label = UILabel()
        label.text = "Vamos organizar sua visita?"
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green4")
        return label
    }()
    
    private let infoContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "Green1")
        view.layer.cornerRadius = 12
        view.layer.shadowColor = UIColor.shadow.cgColor
        view.layer.shadowOpacity = 0.12
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 12
        view.layer.masksToBounds = false
        view.layer.borderWidth = 0.5
        view.layer.borderColor = UIColor(named: "Green3")?.cgColor
        return view
    }()
    
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.text = "Carregando..."
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green4")
        label.numberOfLines = 1
        return label
    }()
    
    private lazy var infoButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .semibold)
        let image = UIImage(systemName: "info.circle.fill", withConfiguration: config)
        button.setImage(image, for: .normal)
        button.tintColor = UIColor(named: "Green4")
        button.addTarget(self, action: #selector(showInfoAlert), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var infoStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [infoLabel, infoButton])
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private let markWeather: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "Weather")
        imageView.tintColor = UIColor(named: "Green4")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private let rushTimeLabel: UILabel = {
        let label = UILabel()
        label.text = "Horário de pico:"
        label.font = UIFont.systemFont(ofSize: 14)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green4")
        label.numberOfLines = 1
        return label
    }()
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()
    
    @objc private func openAddVisitSheet() {
        let addVisitVC = AddVisitViewController()
        addVisitVC.modalPresentationStyle = .pageSheet
        if let sheet = addVisitVC.sheetPresentationController {
            sheet.detents = [.large(), .large()]
            sheet.prefersGrabberVisible = true
            sheet.prefersScrollingExpandsWhenScrolledToEdge = false
            sheet.largestUndimmedDetentIdentifier = .medium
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
        button.tintColor = UIColor(named: "Green5")
        button.addTarget(self, action: #selector(openAddVisitSheet), for: .touchUpInside)
        return button
    }()
    
    private func nextVisitHeader() -> UIStackView {
        let label = UILabel()
        label.text = "Próximas visitas"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textColor = UIColor(named: "Green5")
        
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
        makeVisitsSection()
    }
    
    
    private func renderVisitCards() {
        // Limpa os subviews antigos
        nextVisitStack.subviews.forEach { $0.removeFromSuperview() }
        
        if visitViewModel.numberOfVisits() == 0 {
            let label = UILabel()
            label.text = "Você ainda não tem visitas agendadas"
            label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
            label.textAlignment = .center
            label.textColor = UIColor(named: "Green4")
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
        dayLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        dayLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let dateLabel = UILabel()
        dateLabel.text = date
        dateLabel.font = UIFont.boldSystemFont(ofSize: 22)
        dateLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let monthLabel = UILabel()
        monthLabel.text = month
        monthLabel.font = UIFont.systemFont(ofSize: 13)
        monthLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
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
        
        // Gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(visitCardTapped(_:)))
        card.addGestureRecognizer(tapGesture)
        card.isUserInteractionEnabled = true
        card.tag = index

        // Label de leitura de Data comppleta
        if let visit = visitViewModel.visit(at: index),
           let visitDate = visit.date {
            let (fullDay, fullDate, fullMonth) = VisitViewModel.formatDateComponents(from: visitDate, abbreviated: false)
            card.isAccessibilityElement = true
            card.accessibilityLabel = "Visita agendada para \(fullDay), dia \(fullDate) de \(fullMonth)"
        }
        
        return card
    }
    @objc private func visitCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let cardView = gesture.view else { return }
        let index = cardView.tag
        guard let visit = visitViewModel.visit(at: index) else { return }
        let editVC = EditVisitViewController(visitSelected: visit)
        editVC.visit = visit // :marca_de_verificação_branca: Passe a visita para a próxima tela
        navigationController?.pushViewController(editVC, animated: true)
    }
    
    private func createNextVisitHeader() -> UIStackView {
        let label = UILabel()
        label.text = "Próximas visitas"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textColor = UIColor(named: "Green5")
        
        let stack = UIStackView(arrangedSubviews: [label, addVisitButton])
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        stack.spacing = 8
        
        return stack
    }
    
    private let nextVisitStack: UIView = {
        let container = UIView()
        container.backgroundColor = UIColor(named: "Green1")
        container.layer.cornerRadius = 12
        container.layer.shadowColor = UIColor.shadow.cgColor
        container.layer.shadowOpacity = 0.12
        container.layer.shadowOffset = CGSize(width: 0, height: 4)
        container.layer.shadowRadius = 12
        container.layer.masksToBounds = false
        container.layer.borderWidth = 0.5
        container.layer.borderColor = UIColor(named: "Green3")?.cgColor
        
        
        let titleLabel = UILabel()
        titleLabel.text = "Agende sua primeira visita"
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        titleLabel.textColor = UIColor(named: "Green4")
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
        button.backgroundColor = UIColor(named: "Green1")
        button.layer.cornerRadius = 16
        button.translatesAutoresizingMaskIntoConstraints = false
        button.widthAnchor.constraint(equalToConstant: 150).isActive = true
        button.heightAnchor.constraint(equalToConstant: 131).isActive = true
        
        let image = isSystemImage ? UIImage(systemName: imageName) : UIImage(named: imageName)
        let imageView = UIImageView(image: image)
        imageView.tintColor = UIColor(named: "Yellow5")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.heightAnchor.constraint(equalToConstant: 70).isActive = true
        
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = UIColor(named: "Yellow5")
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
        label.textColor = UIColor(named: "Green5")
        return label
    }()
    
    private lazy var tipsStack: UIView = {
        let container = UIView()
        container.backgroundColor = UIColor(named: "Green1")
        container.layer.cornerRadius = 20
        container.layer.masksToBounds = false
        container.layer.shadowColor = UIColor.black.cgColor
        container.layer.shadowOffset = CGSize(width: 0, height: 4)
        container.layer.shadowOpacity = 0.12
        container.layer.shadowRadius = 6
        container.layer.borderWidth = 0.5
        container.layer.borderColor = UIColor(named: "Green3")?.cgColor
        
        
        let foodButton = createTipButton(title: "Alimentação", imageName: "Fruits", isSystemImage: false, action: #selector(openFood))
        foodButton.backgroundColor = UIColor(named: "Yellow2")
        let hygieneButton = createTipButton(title: "Higiene", imageName: "Higiene", isSystemImage: false, action: #selector(openHygiene))
        hygieneButton.backgroundColor = UIColor(named: "Blue3")
        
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
    
    private func makeVisitsSection() -> UIView {
        let container = RoundedGreenSquareView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.heightAnchor.constraint(equalToConstant: 110).isActive = true
        
        // Scroll View
        let scrollView = UIScrollView() // scroll dos cards
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true
        scrollView.alwaysBounceVertical = false
        scrollView.isScrollEnabled = true
        scrollView.isDirectionalLockEnabled = true
        
        container.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: container.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
        
        // Stack View dentro do ScrollView
        let cardsStack = UIStackView()
        cardsStack.axis = .horizontal
        cardsStack.alignment = .center
        cardsStack.distribution = .equalSpacing
        cardsStack.spacing = 12
        cardsStack.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(cardsStack)
        
        NSLayoutConstraint.activate([
            cardsStack.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor),
            cardsStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 12),
            cardsStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -12),
            cardsStack.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
        
        let visitCount = visitViewModel.numberOfVisits()
        let now = Date()
        
        for index in 0..<visitCount {
            if let (day, date, month) = visitViewModel.formattedVisitAbbreviated(at: index),
               let visit = visitViewModel.visit(at: index),
               let visitDate = visit.date {
                
                let isPast = visitDate < Calendar.current.startOfDay(for: now)
                let color: UIColor = isPast ? .systemGray : cardColors[index % cardColors.count]
                
                let card = makeVisitCard(day: day, date: date, month: month, color: color, index: index)
                cardsStack.addArrangedSubview(card)
            }
        }
        
        return container
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Green2")
        setupUI()
        
        let storedName = UserDefaults.standard.string(forKey: "userName") ?? ""
        greetingLabel.text = storedName.isEmpty ? "Olá!" : "Olá, \(storedName.capitalized)"
        greetingLabel.accessibilityLabel = greetingLabel.text
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.requestLocation()
        
        dateText = getFormattedShortDate()
        
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        
        let daysOfWeek = ["S", "T", "Q", "Q", "S", "S", "D"]
        
        for (index, day) in daysOfWeek.enumerated() {
            let button = UIButton(type: .system)
            button.setTitle(day, for: .normal)
            button.tag = index
            button.addTarget(self, action: #selector(dayButtonTapped(_:)), for: .touchUpInside)
            
            // Personalização visual
            button.backgroundColor = UIColor(named: "Green4")
            button.setTitleColor(UIColor(named: "Green1"), for: .selected)
            button.isSelected = false
            button.layer.cornerRadius = 8
            button.clipsToBounds = true
            button.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                button.widthAnchor.constraint(equalToConstant: 36),
                button.heightAnchor.constraint(equalToConstant: 36)
            ])
            
            
            // ✅ Adiciona o botão ao array dayButtons
            dayButtons.append(button)
            
            // ✅ Adiciona o botão ao stackView
            stackView.addArrangedSubview(button)
        }
        
        dayButtonTapped(dayButtons[0])
        
    }
    
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(greetingLabel)
        contentView.addSubview(infoContainerView)
        contentView.addSubview(textLabel)
        contentView.addSubview(infoLabel)
        contentView.addSubview(infoButton)
        contentView.addSubview(infoStack)
        contentView.addSubview(rushTimeLabel)
        contentView.addSubview(imageView)
        contentView.addSubview(stackView)
        contentView.addSubview(nextVisitLabel)
        contentView.addSubview(nextVisitStack)
        contentView.addSubview(tipsLabel)
        contentView.addSubview(tipsStack)
        contentView.addSubview(markWeather)
        
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        infoLabel.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        nextVisitLabel.translatesAutoresizingMaskIntoConstraints = false
        nextVisitStack.translatesAutoresizingMaskIntoConstraints = false
        tipsLabel.translatesAutoresizingMaskIntoConstraints = false
        tipsStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        infoContainerView.translatesAutoresizingMaskIntoConstraints = false
        rushTimeLabel.translatesAutoresizingMaskIntoConstraints = false
        infoButton.translatesAutoresizingMaskIntoConstraints = false
        markWeather.translatesAutoresizingMaskIntoConstraints = false
        infoStack.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            // scrollView constraints
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            // contentView constraints
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor), // Importante para scroll vertical
            
            infoContainerView.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 50),
            infoContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            infoContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),
            infoContainerView.bottomAnchor.constraint(equalTo: markWeather.bottomAnchor, constant: -5),
            
            // Element constraints
            greetingLabel.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: 10),
            greetingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            greetingLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            textLabel.topAnchor.constraint(equalTo: greetingLabel.bottomAnchor, constant: 10),
            textLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            textLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            infoStack.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: 30),
               infoStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            infoStack.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -20),
            
            infoLabel.topAnchor.constraint(equalTo: textLabel.bottomAnchor, constant: 30),
            infoLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            infoLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            infoButton.topAnchor.constraint(equalTo: infoLabel.topAnchor, constant: 0),
            infoButton.leadingAnchor.constraint(equalTo: infoLabel.leadingAnchor, constant: 300),
            infoButton.trailingAnchor.constraint(equalTo: infoLabel.trailingAnchor, constant: 0),
            
            rushTimeLabel.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 15),
            rushTimeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            
            imageView.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 20),
            imageView.leadingAnchor.constraint(equalTo: infoLabel.leadingAnchor, constant: -30),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 350),
            imageView.heightAnchor.constraint(equalToConstant: 150),
            
            stackView.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: -10),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            markWeather.topAnchor.constraint(equalTo: stackView.topAnchor, constant: 35),
            markWeather.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            nextVisitLabel.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 50),
            nextVisitLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nextVisitLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            nextVisitStack.topAnchor.constraint(equalTo: nextVisitLabel.bottomAnchor, constant: 10),
            nextVisitStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nextVisitStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            nextVisitStack.heightAnchor.constraint(equalToConstant: 130),
            
            tipsLabel.topAnchor.constraint(equalTo: nextVisitStack.bottomAnchor, constant: 30),
            tipsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            tipsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            tipsStack.topAnchor.constraint(equalTo: tipsLabel.bottomAnchor, constant: 12),
            tipsStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            tipsStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            tipsStack.heightAnchor.constraint(equalToConstant: 172),
            
            // Esta constraint é essencial para que o contentView saiba até onde se estender
            tipsStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    @objc func dayButtonTapped(_ sender: UIButton) {
        // Array com as imagens para cada dia da semana
        let images = [
            UIImage(named: "RushTime1"),   // Segunda-feira
            UIImage(named: "RushTime2"),   // Terça-feira
            UIImage(named: "RushTime3"),   // Quarta-feira
            UIImage(named: "RushTime4"),  // Quinta-feira
            UIImage(named: "RushTime5"),  // Sexta-feira
            UIImage(named: "RushTime6"),  // Sábado
            UIImage(named: "RushTime7")    // Domingo
        ]
        
        // Usar o índice do botão (tag) para acessar a imagem correspondente
        
        imageView.image = images[sender.tag]
        
        for button in dayButtons {
            button.backgroundColor = UIColor(named: "Green3")
            button.setTitleColor(UIColor(named: "Green1"), for: .normal)
        }
        
        sender.backgroundColor = UIColor(named: "Green5")
        sender.setTitleColor(UIColor(named: "Green1"), for: .normal)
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
    
    @objc private func showInfoAlert() {
        let alert = UIAlertController(
            title: "Informações",
            message: """
            As informações dos gráficos de horário de pico não são atualizadas em tempo real e são baseadas em estimativas.
            """,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Ver recursos do  Weather", style: .default, handler: { _ in
            if let url = URL(string: "https://weatherkit.apple.com/legal-attribution.html") {
                UIApplication.shared.open(url)
            }
        }))

        alert.addAction(UIAlertAction(title: "OK", style: .cancel, handler: nil))

        present(alert, animated: true)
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
            infoLabel.text = "\(loc)        \(date) | \(temp)"
            infoLabel.textColor = UIColor(named: "Green5")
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
        infoLabel.textColor = UIColor(named: "Green5")
    }
}



#Preview {
    VisitScreenViewController()
}


