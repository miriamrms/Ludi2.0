//
//  EditVisitViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

import UIKit
import CoreData
import UserNotifications

class EditVisitViewController: UIViewController {
    
    var visit: Visit?
    
    var visitSelected: Visit
    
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
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let editButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Editar", for: .normal)
        button.setTitleColor(UIColor(named: "Black"), for: .normal)
        button.addTarget(self, action: #selector(saveVisit), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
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
        label.textColor = UIColor(named: "Green5")
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let dateContainer: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "Green1") // Escolha a cor desejada para o fundo
        view.layer.cornerRadius = 12
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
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
    
    private let deleteButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Excluir visita", for: .normal)
        button.setTitleColor(UIColor(named: "Green1"), for: .normal)
        button.backgroundColor = UIColor(named: "Green5")
        button.layer.cornerRadius = 10
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(deleteVisit), for: .touchUpInside)
        return button
    }()

    
    init(visitSelected: Visit) {
        self.visitSelected = visitSelected
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Green2")
        setupUI()
        
        title = "Sua Visita"
        
        // 📆 Formatar a data do visitSelected
        if let visitDate = visitSelected.date {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM EEE" // Ex: 18 Fev Mon
            formatter.locale = Locale(identifier: "pt_BR")
            let dateString = formatter.string(from: visitDate)
            
            dateLabel.text = dateString.uppercased()
        } else {
            dateLabel.text = "Data não disponível"
        }
        
//        locationLabel.text = visitSelected.location ?? "Local não disponível"
//        temperatureLabel.text = visitSelected.temperature ?? "--°C"
        
    }
    
    
    private func setupUI() {
        
        view.addSubview(topBar)
        topBar.addSubview(editButton)
        
        // Card central
        view.addSubview(backgroundCard)
        view.addSubview(deleteButton)
        
        let weatherStackView = UIStackView(arrangedSubviews: [locationLabel, dateLabel, temperatureLabel])
        weatherStackView.axis = .horizontal
        weatherStackView.spacing = 20
        weatherStackView.alignment = .center
        weatherStackView.translatesAutoresizingMaskIntoConstraints = false
        weatherStackView.distribution = .fillEqually
        view.addSubview(weatherStackView)
        
        infoContainerView.addSubview(weatherImageView)
        infoContainerView.addSubview(dateLabel)
        
        view.addSubview(textListLabel)
        
        let checklistVC = ChecklistViewController()
            checklistVC.parentViewModel = self.visitViewModel

            if let checklistStrings = visitSelected.checklist as? [String] {
                checklistVC.items = checklistStrings.map { ChecklistItem(text: $0, isChecked: false) }
            }

            addChild(checklistVC)
            view.addSubview(checklistVC.view)
            checklistVC.view.translatesAutoresizingMaskIntoConstraints = false
            checklistVC.didMove(toParent: self)
        
        view.addSubview(infoContainerView)
        infoContainerView.addSubview(weatherStackView)
        
        
        // Constraints para a Top Bar (onde ficam os botões e título)
        NSLayoutConstraint.activate([
            topBar.topAnchor.constraint(equalTo: view.topAnchor),
            topBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            topBar.heightAnchor.constraint(equalToConstant: 120),
            
//            editButton.topAnchor.constraint(equalTo: topBar.topAnchor, constant: 40),
            editButton.centerYAnchor.constraint(equalTo: topBar.centerYAnchor, constant: 15),
            editButton.trailingAnchor.constraint(equalTo: topBar.trailingAnchor, constant: -25),
            
            
//            backgroundCard.topAnchor.constraint(equalTo: topBar.bottomAnchor, constant: -20),
//            backgroundCard.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            backgroundCard.widthAnchor.constraint(equalToConstant: 320),
//            backgroundCard.heightAnchor.constraint(equalToConstant: 84),
//            
//            weatherStackView.topAnchor.constraint(equalTo: backgroundCard.bottomAnchor, constant: -60),
//            weatherStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 80),
//            weatherStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            infoContainerView.topAnchor.constraint(equalTo: topBar.bottomAnchor, constant: 15),
            infoContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            infoContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            infoContainerView.heightAnchor.constraint(equalToConstant: 185),
            
            dateLabel.topAnchor.constraint(equalTo: infoContainerView.topAnchor, constant: 20),
            dateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            weatherImageView.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 10),
            weatherImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            weatherImageView.widthAnchor.constraint(equalToConstant: 350),
            weatherImageView.heightAnchor.constraint(equalToConstant: 150),
            
            textListLabel.topAnchor.constraint(equalTo: weatherImageView.bottomAnchor, constant: 30),
            textListLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            
            checklistVC.view.topAnchor.constraint(equalTo: textListLabel.bottomAnchor, constant: 20),
            checklistVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            checklistVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            checklistVC.view.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -60),
            
            deleteButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            deleteButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            deleteButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -15),
            deleteButton.heightAnchor.constraint(equalToConstant: 44)
            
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
        // Combina a data e hora selecionadas
        
    }
    
    @objc private func deleteVisit() {
        guard let visit = self.visit else { return }

        let alert = UIAlertController(title: "Excluir Visita", message: "Tem certeza que deseja excluir esta visita?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel, handler: nil))
        
        alert.addAction(UIAlertAction(title: "Excluir", style: .destructive, handler: { _ in
            // Formatar a data da visita para um formato legível
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd/MM/yyyy HH:mm"
            
            let visit = self.visitSelected
            self.visitViewModel.deleteVisit(visit: visit)
        
            
            if let visitDate = visit.date {
                let formattedDate = dateFormatter.string(from: visitDate)
                print("🗑️ Visita excluída: em \(formattedDate)")
            } else {
                print("🗑️ Visita excluída: data desconhecida")
            }
            
            if let context = visit.managedObjectContext {
                context.delete(visit)
                try? context.save()
            }
            self.navigationController?.popViewController(animated: true)
        }))
        
        present(alert, animated: true)
    }
    
    @objc private func cancelAction() {
        // Ação de cancelamento, volta para a tela anterior
        self.dismiss(animated: true, completion: nil)
    }
}


//#Preview{
//    EditVisitViewController(visitSelected: /*.cons*/)
//}

