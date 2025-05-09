//
//  AddVisitViewController.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 16/04/25.
//
import UIKit
import CoreData
import UserNotifications

class AddVisitViewController: UIViewController {
    
    let visitViewModel = VisitScreenViewModel()
    var locationText: String?
    var dateText: String?
    var temperatureText: String?
    var selectedNotificationOffset: TimeInterval?
    var selectedDateAndTime: Date?
    
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.textColor = .darkGray
        label.numberOfLines = 0
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    
    private let topBar: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.translatesAutoresizingMaskIntoConstraints = false
        picker.tintColor = UIColor(named: "Green4")
        return picker
    }()
    
    private let timePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .time
        picker.translatesAutoresizingMaskIntoConstraints = false
        picker.tintColor = UIColor(named: "Green4")
        return picker
    }()
    
    private let backgroundCard: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "Green1")
        view.layer.cornerRadius = 10
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 8
        view.layer.shadowOpacity = 0.1
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let cancelButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Cancelar", for: .normal)
        button.setTitleColor(UIColor(named: "Green4"), for: .normal)
        button.addTarget(self, action: #selector(cancelAction), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Salvar", for: .normal)
        button.setTitleColor(UIColor(named: "Black"), for: .normal)
        button.addTarget(self, action: #selector(saveVisit), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Nova visita"
        label.textAlignment = .center
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let textWeatherLabel: UILabel = {
        let label = UILabel()
        label.text = "Como estará o dia"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "Green5")
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let locationLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green5")
        label.numberOfLines = 1
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green5")
        label.numberOfLines = 1
        return label
    }()
    
    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Green5")
        label.numberOfLines = 1
        return label
    }()
    
    private let weatherImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "RushTime1")
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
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
    
    
    private let textListLabel: UILabel = {
        let label = UILabel()
        label.text = "O que levar"
        label.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
        label.textAlignment = .center
        label.textColor = UIColor(named: "Green5")
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Green2")
        setupUI()
        
        locationLabel.text = locationText ?? "Recife, PE"
        dateLabel.text = dateText ?? "09/05"
        temperatureLabel.text = temperatureText ?? "27°"
        
    }
    
    private func setupUI() {
        // Adiciona a view de topo
        view.addSubview(topBar)
        topBar.addSubview(cancelButton)
        topBar.addSubview(saveButton)
        topBar.addSubview(titleLabel)
        
        // Card central
        view.addSubview(backgroundCard)
        backgroundCard.addSubview(datePicker)
        backgroundCard.addSubview(timePicker)
        
        // Informações do clima
        view.addSubview(textWeatherLabel)
//
        // Coloca as labels de localização, data e temperatura lado a lado
        let weatherStackView = UIStackView(arrangedSubviews: [locationLabel, dateLabel, temperatureLabel])
        weatherStackView.axis = .horizontal
        weatherStackView.spacing = 20
        weatherStackView.alignment = .center
        weatherStackView.translatesAutoresizingMaskIntoConstraints = false
        weatherStackView.distribution = .fillEqually
        infoContainerView.addSubview(weatherStackView)
        
        infoContainerView.addSubview(weatherImageView)
        
        view.addSubview(textListLabel)
        
        let checklistVC = ChecklistViewController()
        checklistVC.parentViewModel = self.visitViewModel
        addChild(checklistVC)
        view.addSubview(checklistVC.view)
        checklistVC.view.translatesAutoresizingMaskIntoConstraints = false
        checklistVC.didMove(toParent: self)
        
        view.addSubview(infoContainerView)
        infoContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        infoContainerView.addSubview(rushTimeLabel)
        rushTimeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        
        // Constraints para a Top Bar (onde ficam os botões e título)
        NSLayoutConstraint.activate([
            topBar.topAnchor.constraint(equalTo: view.topAnchor),
            topBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            topBar.heightAnchor.constraint(equalToConstant: 60), // altura da top bar
            
            cancelButton.leadingAnchor.constraint(equalTo: topBar.leadingAnchor, constant: 15),
            cancelButton.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            
            saveButton.trailingAnchor.constraint(equalTo: topBar.trailingAnchor, constant: -15),
            saveButton.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            
            titleLabel.centerXAnchor.constraint(equalTo: topBar.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: topBar.centerYAnchor),
            
            backgroundCard.topAnchor.constraint(equalTo: datePicker.topAnchor, constant: -10),
            backgroundCard.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            backgroundCard.widthAnchor.constraint(equalToConstant: 353),
            backgroundCard.heightAnchor.constraint(equalToConstant: 56),
            
            textWeatherLabel.topAnchor.constraint(equalTo: backgroundCard.topAnchor, constant: 80),
            textWeatherLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            datePicker.topAnchor.constraint(equalTo: titleLabel.topAnchor, constant: 60),
            datePicker.leadingAnchor.constraint(equalTo: backgroundCard.leadingAnchor, constant: -20),
            datePicker.widthAnchor.constraint(equalToConstant: 140),
            
            timePicker.topAnchor.constraint(equalTo: titleLabel.topAnchor, constant: 60),
            timePicker.leadingAnchor.constraint(equalTo: datePicker.trailingAnchor, constant: 6),
            timePicker.widthAnchor.constraint(equalToConstant: 90),
            
            infoContainerView.topAnchor.constraint(equalTo: textWeatherLabel.bottomAnchor, constant: 15),
            infoContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            infoContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            infoContainerView.heightAnchor.constraint(equalToConstant: 185),
      
            weatherStackView.topAnchor.constraint(equalTo: infoContainerView.topAnchor, constant: 16),
            weatherStackView.leadingAnchor.constraint(equalTo: infoContainerView.leadingAnchor, constant: 30),
            weatherStackView.trailingAnchor.constraint(equalTo: infoContainerView.trailingAnchor, constant: -20),
            
            rushTimeLabel.topAnchor.constraint(equalTo: weatherStackView.topAnchor, constant: 31),
            rushTimeLabel.leadingAnchor.constraint(equalTo: infoContainerView.leadingAnchor, constant: 30),
            
            // Imagem do clima
            weatherImageView.topAnchor.constraint(equalTo: rushTimeLabel.topAnchor, constant: 12),
            weatherImageView.centerXAnchor.constraint(equalTo: infoContainerView.centerXAnchor),
            weatherImageView.widthAnchor.constraint(equalToConstant: 330),
            weatherImageView.heightAnchor.constraint(equalToConstant: 118),
            
            textListLabel.topAnchor.constraint(equalTo: infoContainerView.bottomAnchor, constant: 20),
            textListLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            checklistVC.view.topAnchor.constraint(equalTo: textListLabel.bottomAnchor, constant: 20),
            checklistVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            checklistVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            checklistVC.view.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
            
        ])
    }
    
    private func scheduleLocalNotification(at date: Date, date visitDate: Date) {
        let content = UNMutableNotificationContent()
        content.title = "Sua visita é hoje!"
        
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        let timeString = formatter.string(from: visitDate)
        
        content.body = "Hoje às \(timeString)"
        content.sound = .default
        
        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Erro ao agendar notificação: \(error)")
            } else {
                print("✅ Notificação agendada para \(date)")
            }
        }
    }
    
    @objc private func saveVisit() {
        let selectedDate = datePicker.date
        let selectedTime = timePicker.date
        
        
        let calendar = Calendar.current
        let combinedDate = calendar.date(bySettingHour: calendar.component(.hour, from: selectedTime),
                                         minute: calendar.component(.minute, from: selectedTime),
                                         second: 0, of: selectedDate)
        
        if let finalDate = combinedDate {
            self.selectedDateAndTime = finalDate
            
            // Cria a visita
            visitViewModel.createVisit(date: finalDate)
            
            // Agendar a notificação para esse horário
            scheduleLocalNotification(at: finalDate, date: finalDate)
            
        }
        
        self.dismiss(animated: true, completion: nil)
    }
    
    
    @objc private func cancelAction() {
        // Ação de cancelamento, volta para a tela anterior
        self.dismiss(animated: true, completion: nil)
    }
}


#Preview{
    AddVisitViewController()
}
