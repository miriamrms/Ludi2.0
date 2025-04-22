//
//  ChecklistViewController.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 21/04/25.
//


import UIKit

class ChecklistViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private var items: [ChecklistItem] = [ChecklistItem(text: "", isChecked: false)]
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTable()
    }
    
    private func setupTable() {
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(ChecklistCell.self, forCellReuseIdentifier: "ChecklistCell")
        tableView.separatorStyle = .none
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
    
    // MARK: - TableView
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ChecklistCell", for: indexPath) as? ChecklistCell else {
            return UITableViewCell()
        }
        
        let item = items[indexPath.row]
        cell.textField.text = item.text
        let imageName = item.isChecked ? "checkmark.square" : "square"
        cell.checkbox.setImage(UIImage(systemName: imageName), for: .normal)
        
        cell.onTextCommitted = { [weak self] text in
            guard let self = self else { return }
            self.items[indexPath.row].text = text
            
            if indexPath.row == self.items.count - 1 && !text.isEmpty {
                self.items.append(ChecklistItem(text: "", isChecked: false))
                self.tableView.reloadData()
            }
        }
        
        return cell
    }
}
