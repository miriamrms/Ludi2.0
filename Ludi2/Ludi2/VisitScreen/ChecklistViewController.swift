//
//  ChecklistViewController.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 21/04/25.
//


import UIKit

class ChecklistViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    var selectedDateAndTime: Date?
    
    var items: [ChecklistItem] = [ChecklistItem(text: "", isChecked: false)]
    
    private let tableView = UITableView()
    
    
    
    weak var parentViewModel: VisitScreenViewModel?
    
    private let notifyButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("  Ativar notificação", for: .normal)
        button.setTitleColor(UIColor(named: "Green5"), for: .normal)
        button.backgroundColor = UIColor(named: "Green1")
        button.layer.cornerRadius = 12
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        //adicionar icone de seta posteriormente e alinhar à esquerda
//        button.contentHorizontalAlignment = .left
//        button.contentEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 0)
//        button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 0)
        let bellImage = UIImage(systemName: "bell")?.withRenderingMode(.alwaysTemplate)
        button.setImage(bellImage, for: .normal)
        button.tintColor = UIColor(named: "Green5")
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(scheduleNotification), for: .touchUpInside)
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.05
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowRadius = 2
        
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //fetch item2
        setupTable()
        tableView.keyboardDismissMode = .interactive
        configureKeyboardObservers()
        
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, error in
            if granted {
                print("Permissão para notificações concedida.")
            } else {
                print("Permissão negada.")
            }
        }
    }
    
    private func configureKeyboardObservers() {
        NotificationCenter.default.addObserver(self, selector: #selector(adjustForKeyboard),
                                               name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(adjustForKeyboard),
                                               name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    private func setupTable() {
        view.addSubview(tableView)
        view.addSubview(notifyButton)

        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(ChecklistCell.self, forCellReuseIdentifier: "ChecklistCell")
        tableView.separatorStyle = .none
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.layer.cornerRadius = 8
        tableView.backgroundColor = UIColor(named: "Green1")
//        tableView.layer.masksToBounds = false
        tableView.layer.shadowColor = UIColor.shadow.cgColor
        tableView.layer.shadowOpacity = 0.08
        tableView.layer.shadowOffset = CGSize(width: 0, height: 4)
        tableView.layer.shadowRadius = 8
        tableView.layer.borderWidth = 0.5
        tableView.layer.borderColor = UIColor(named: "Green3")?.cgColor

        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: notifyButton.topAnchor, constant: -16),

            notifyButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            notifyButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            notifyButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            notifyButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    private func scheduleLocalNotification(at date: Date) {
        let content = UNMutableNotificationContent()
        content.title = "Sua visita é hoje!"
        
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        let timeString = formatter.string(from: date)
        
        content.body = "Hoje às \(timeString)"
        content.sound = .default

        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Erro ao agendar notificação:", error)
            } else {
                print("Notificação agendada para:", date)
            }
        }
    }
    
    // MARK: - TableView
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
//        return items2.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ChecklistCell", for: indexPath) as? ChecklistCell else {
            return UITableViewCell()
        }
        
        //fetch
        
        let item = items[indexPath.row]
//        let item = items2[indexPath.row]
        cell.textField.text = item.text
        let imageName = item.isChecked ? "checkmark.square" : "square"
        cell.checkbox.setImage(UIImage(systemName: imageName), for: .normal)
        
        cell.onTextCommitted = { [weak self] text in
            guard let self = self else { return }
            self.items[indexPath.row].text = text
            let item = ChecklistItem(text: text, isChecked: false)
            parentViewModel?.checklist.append(item)
//
            if indexPath.row == self.items.count - 1 && !text.isEmpty {
                self.items.append(ChecklistItem(text: "", isChecked: false))
                self.tableView.reloadData()
            }
        }
        
        return cell
    }
    
    @objc private func adjustForKeyboard(notification: Notification) {
        guard let keyboardValue = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }

        let keyboardScreenEndFrame = keyboardValue.cgRectValue
        let keyboardViewEndFrame = view.convert(keyboardScreenEndFrame, from: view.window)

        if notification.name == UIResponder.keyboardWillHideNotification {
            tableView.contentInset = .zero
        } else {
            tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: keyboardViewEndFrame.height + 16, right: 0)
        }

        tableView.scrollIndicatorInsets = tableView.contentInset
    }
    
    @objc private func scheduleNotification() {
        let alert = UIAlertController(title: "Quando gostaria de ser notificado?", message: nil, preferredStyle: .actionSheet)

        let options: [(String, TimeInterval)] = [
            ("5 minutos antes", -300),
            ("30 minutos antes", -1800),
            ("1 hora antes", -3600),
            ("1 dia antes", -86400)
        ]

        for (title, offset) in options {
            alert.addAction(UIAlertAction(title: title, style: .default, handler: { [self] _ in
                
                parentViewModel?.notification = title
                
                if let parent = self.parent as? AddVisitViewController {
                    parent.selectedNotificationOffset = offset
                }
            }))
        }

        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
}

#Preview {
    ChecklistViewController()
}
