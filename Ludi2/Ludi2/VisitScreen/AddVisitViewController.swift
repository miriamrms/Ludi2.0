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
    var selectedDateAndTime: Date?  // Variável para armazenar a data e hora combinadas
    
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
        picker.tintColor = .systemBlue
        return picker
    }()
    
    private let timePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .time
        picker.translatesAutoresizingMaskIntoConstraints = false
        picker.tintColor = .systemBlue
        return picker
    }()
    
    private let backgroundCard: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "lightGray")
        view.layer.cornerRadius = 12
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
        label.font = UIFont.boldSystemFont(ofSize: 14)
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 14)
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 14)
        label.textColor = .darkGray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let weatherImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "RushTime1")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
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
        dateLabel.text = dateText ?? "22/04"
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
        
        // Coloca as labels de localização, data e temperatura lado a lado
        let weatherStackView = UIStackView(arrangedSubviews: [locationLabel, dateLabel, temperatureLabel])
        weatherStackView.axis = .horizontal
        weatherStackView.spacing = 20
        weatherStackView.alignment = .center
        weatherStackView.translatesAutoresizingMaskIntoConstraints = false
        weatherStackView.distribution = .fillEqually
        view.addSubview(weatherStackView)
        
        view.addSubview(weatherImageView)
        
        view.addSubview(textListLabel)
        
        let checklistVC = ChecklistViewController()
        checklistVC.parentViewModel = self.visitViewModel
        addChild(checklistVC)
        view.addSubview(checklistVC.view)
        checklistVC.view.translatesAutoresizingMaskIntoConstraints = false
        checklistVC.didMove(toParent: self)
        
        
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
            
            backgroundCard.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 15),
            backgroundCard.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            backgroundCard.widthAnchor.constraint(equalToConstant: 320),
            backgroundCard.heightAnchor.constraint(equalToConstant: 84),
            
            datePicker.topAnchor.constraint(equalTo: titleLabel.topAnchor, constant: 60),
            datePicker.leadingAnchor.constraint(equalTo: backgroundCard.leadingAnchor, constant: -20),
            datePicker.widthAnchor.constraint(equalToConstant: 140),
            
            timePicker.topAnchor.constraint(equalTo: titleLabel.topAnchor, constant: 60),
            timePicker.leadingAnchor.constraint(equalTo: datePicker.trailingAnchor, constant: 20),
            timePicker.widthAnchor.constraint(equalToConstant: 140),
            
            textWeatherLabel.topAnchor.constraint(equalTo: timePicker.bottomAnchor, constant: 30),
            textWeatherLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            
            weatherStackView.topAnchor.constraint(equalTo: textWeatherLabel.bottomAnchor, constant: 20),
            weatherStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            weatherStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            weatherImageView.topAnchor.constraint(equalTo: weatherStackView.bottomAnchor, constant: 20),
            weatherImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            weatherImageView.widthAnchor.constraint(equalToConstant: 350),
            weatherImageView.heightAnchor.constraint(equalToConstant: 150),
            
            textListLabel.topAnchor.constraint(equalTo: weatherImageView.bottomAnchor, constant: 30),
            textListLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            
            checklistVC.view.topAnchor.constraint(equalTo: textListLabel.bottomAnchor, constant: 20),
            checklistVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            checklistVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            checklistVC.view.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
            
        ])
    }
    
//    private func scheduleLocalNotification(at date: Date, date visitDate: Date) {
//        let content = UNMutableNotificationContent()
//        content.title = "Sua visita é hoje!"
//        
//        let formatter = DateFormatter()
//        formatter.dateFormat = "HH:mm"
//        let timeString = formatter.string(from: visitDate)
//        
//        content.body = "Hoje às \(timeString)"
//        content.sound = .default
//        
//        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: date)
//        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
//        
//        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
//        
//        UNUserNotificationCenter.current().add(request) { error in
//            if let error = error {
//                print("Erro ao agendar notificação: \(error)")
//            } else {
//                print("✅ Notificação agendada para \(date)")
//            }
//        }
//    }
    
    private func scheduleLocalNotification(triggerDate: Date, visitDate: Date) {
        let content = UNMutableNotificationContent()
        content.title = "Sua visita é hoje!"

        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        let timeString = formatter.string(from: visitDate)

        content.body = "Hoje às \(timeString)"
        content.sound = .default

        let components = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: triggerDate)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)

        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Erro ao agendar notificação: \(error)")
            } else {
                print("✅ Notificação agendada para \(triggerDate)")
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

            if let date = selectedDateAndTime {
                visitViewModel.createVisit(date: date)

                if let offset = selectedNotificationOffset {
                    let notifyAt = date.addingTimeInterval(-offset)

                    if notifyAt > Date() {
                        scheduleLocalNotification(triggerDate: notifyAt, visitDate: date)

                    } else {
                        print("⛔️ Data da notificação já passou. Nada será agendado.")
                    }
                }
            }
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
