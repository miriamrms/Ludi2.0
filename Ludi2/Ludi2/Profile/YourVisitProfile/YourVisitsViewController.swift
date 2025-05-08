//
//  YourVisitsViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 16/04/25.
//

// This ViewController creates and sets up my visits screen that is accessible through the profile

import UIKit

class YourVisitsViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    private let fixedColors: [UIColor] = [
        UIColor(named: "Blue3") ?? .systemBlue,
        UIColor(named: "Red3") ?? .systemRed,
        UIColor(named: "Yellow3") ?? .systemYellow,
        UIColor(named: "Orange3") ?? .systemOrange,
        UIColor(named: "Green3") ?? .systemGreen
    ]

    private let tableView = UITableView()
    private let viewModel = VisitViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(named: "White") ?? .systemGroupedBackground
        title = "Suas Visitas"

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.backward"),
            style: .plain,
            target: self,
            action: #selector(backToProfile)
        )
        
        navigationItem.rightBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        
        navigationItem.leftBarButtonItem?.accessibilityLabel = "Voltar para o perfil"
        navigationItem.leftBarButtonItem?.isAccessibilityElement = true

        navigationItem.title = "Suas Visitas"
        navigationController?.navigationBar.accessibilityLabel = "Barra de navegação com título Suas Visitas"
        navigationController?.navigationBar.isAccessibilityElement = true

        setupTableView()
    }


    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
    }

    private func setupNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: "Green1") ?? .systemGreen
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black

        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
        navigationController?.navigationBar.tintColor = UIColor(named: "Black") ?? .black
    }

    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }

    private func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.accessibilityLabel = "Lista de visitas do usuário"
        tableView.isAccessibilityElement = true


        let screenHeight = UIScreen.main.bounds.height
        let height: CGFloat = {
            if screenHeight < 700 { return 400 }
            else if screenHeight < 800 { return 480 }
            else { return 560 }
        }()

        NSLayoutConstraint.activate([
            tableView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            tableView.heightAnchor.constraint(equalToConstant: height),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])

        tableView.register(VisitCell.self, forCellReuseIdentifier: "VisitCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
    }

    // MARK: - TableView DataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfVisits()
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let height = UIScreen.main.bounds.height
        if height < 700 {
            return 40
        } else if height < 800 {
            return 80
        } else {
            return 60
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard let visit = viewModel.visit(at: indexPath.row) else { return }

        let editVC = EditVisitViewController(visitSelected: visit)
        editVC.visit = visit
        
        navigationItem.backButtonDisplayMode = .minimal
        
        navigationController?.pushViewController(editVC, animated: true)
    }


    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "VisitCell", for: indexPath) as? VisitCell,
              let visit = viewModel.visit(at: indexPath.row),
              let formatted = viewModel.formattedVisitFull(at: indexPath.row),
              let visitDate = visit.date else {
            return UITableViewCell()
        }

        let now = Date()
        let isPast = visitDate < Calendar.current.startOfDay(for: now)
        let color = isPast ? .gray : fixedColors[indexPath.row % fixedColors.count]
        let isFirst = indexPath.row == 0
        let isLast = indexPath.row == viewModel.numberOfVisits() - 1
        
        // Tá abreviado na UI, mas para acessibilidade tá com nomes completos
        if let fullFormatted = viewModel.formattedVisitFull(at: indexPath.row) {
            cell.accessibilityLabel = "\(fullFormatted.day), \(fullFormatted.date) de \(fullFormatted.month). \(isPast ? "Visita passada." : "Visita futura.")"
        }
        cell.isAccessibilityElement = true



        cell.configure(
            day: formatted.day,
            date: formatted.date,
            month: formatted.month,
            color: color,
            isPast: isPast,
            isFirst: isFirst,
            isLast: isLast
        )

        return cell
    }
}
