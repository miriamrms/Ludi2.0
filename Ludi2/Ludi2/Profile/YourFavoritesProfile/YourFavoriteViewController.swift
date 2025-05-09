//
//  YourFavoriteViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

// Tela que cria a lista com as atividades favoritas

//import UIKit
//
//class YourFavoritesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
//    
//    private let tableView = UITableView()
//    private let viewModel = FavoriteViewModel()
//
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        view.backgroundColor = UIColor(named: "White") ?? .systemGroupedBackground
//        title = "Suas Atividades Favoritas"
//        
//        navigationItem.leftBarButtonItem = UIBarButtonItem(
//            image: UIImage(systemName: "chevron.backward"),
//            style: .plain,
//            target: self,
//            action: #selector(backToProfile)
//        )
//        
//        navigationItem.rightBarButtonItem = UIBarButtonItem(
//            title: "Editar",
//            style: .plain,
//            target: self,
//            action: #selector(editButtonTapped)
//        )
//        
//        navigationItem.rightBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
//        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
//        
//        navigationItem.leftBarButtonItem?.accessibilityLabel = "Voltar para o perfil"
//        navigationItem.leftBarButtonItem?.isAccessibilityElement = true
//
//        navigationItem.rightBarButtonItem?.accessibilityLabel = "Botão para editar ou excluir atividades favoritas"
//        navigationItem.rightBarButtonItem?.isAccessibilityElement = true
//
//        navigationController?.navigationBar.accessibilityLabel = "Barra de navegação com o título Suas Atividades Favoritas"
//        navigationController?.navigationBar.isAccessibilityElement = true
//
//
//        
//        setupTableView()
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        setupNavigationBarAppearance()
//        viewModel.fetchFavorites()
//        tableView.reloadData()
//    }
//    
//    private func setupNavigationBarAppearance() {
//        let appearance = UINavigationBarAppearance()
//        appearance.configureWithOpaqueBackground()
//        appearance.backgroundColor = UIColor(named: "Green1") ?? .systemGreen
//        appearance.titleTextAttributes = [
//            .foregroundColor: UIColor(named: "Black") ?? .black
//        ]
//        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
//
//        navigationController?.navigationBar.prefersLargeTitles = false
//        navigationController?.navigationBar.standardAppearance = appearance
//        navigationController?.navigationBar.scrollEdgeAppearance = appearance
//        navigationController?.navigationBar.compactAppearance = appearance
//        navigationController?.navigationBar.tintColor = .black
//    }
//    
//    @objc private func backToProfile() {
//        navigationController?.popViewController(animated: true)
//    }
//    
//    private func setupTableView() {
//        
//        tableView.allowsMultipleSelectionDuringEditing = true
//        view.addSubview(tableView)
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//
//        let screenHeight = UIScreen.main.bounds.height
//        let height: CGFloat = {
//            if screenHeight < 700 { return 400 }
//            else if screenHeight < 800 { return 480 }
//            else { return 560 }
//        }()
//
//        NSLayoutConstraint.activate([
//            tableView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            tableView.heightAnchor.constraint(equalToConstant: height),
//            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
//            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
//        ])
//
//        tableView.register(VisitCell.self, forCellReuseIdentifier: "VisitCell")
//        tableView.dataSource = self
//        tableView.delegate = self
//        tableView.separatorStyle = .none
//        tableView.backgroundColor = .clear
//        
//        tableView.accessibilityLabel = "Lista de atividades favoritas do usuário"
//        tableView.isAccessibilityElement = true
//
//    }
//    
//    @objc private func editButtonTapped() {
//        let isEditing = tableView.isEditing
//        tableView.setEditing(!isEditing, animated: true)
//        navigationItem.rightBarButtonItem?.title = isEditing ? "Editar" : "Excluir"
//
//        if isEditing {
//            if !viewModel.selectedIndexes.isEmpty {
//                let alert = UIAlertController(
//                    title: "Excluir Favoritos",
//                    message: "Deseja excluir as atividades selecionadas?",
//                    preferredStyle: .alert
//                )
//                alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel, handler: { _ in
//                    self.viewModel.clearSelection()
//                    self.tableView.reloadData()
//                }))
//                alert.addAction(UIAlertAction(title: "Excluir", style: .destructive, handler: { _ in
//                    self.viewModel.deleteSelectedFavorites()
//                    self.tableView.reloadData()
//                }))
//                present(alert, animated: true)
//            } else {
//                viewModel.clearSelection()
//                tableView.reloadData()
//            }
//        }
//    }
//    
//    // MARK: - TableView DataSource
//    
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return viewModel.numberOfFavorites()
//    }
//    
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        
//        let height = UIScreen.main.bounds.height
//        if height < 700 {
//            return 40
//        } else if height < 800 {
//            return 80
//        } else {
//            return 60
//        }
//    }
//
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        guard let cell = tableView.dequeueReusableCell(withIdentifier: "VisitCell", for: indexPath) as? VisitCell,
//              let favorite = viewModel.favorite(at: indexPath.row) else {
//            return UITableViewCell()
//        }
//        
//        if tableView.isEditing {
//            if viewModel.isSelected(at: indexPath.row) {
//                cell.accessoryType = .checkmark
//            } else {
//                cell.accessoryType = .none
//            }
//        } else {
//            cell.accessoryType = .none
//        }
//
//
//        let colors: [UIColor] = [
//            UIColor(named: "Blue3") ?? .systemBlue,
//            UIColor(named: "Red3") ?? .systemRed,
//            UIColor(named: "Yellow3") ?? .systemYellow,
//            UIColor(named: "Orange3") ?? .systemOrange,
//            UIColor(named: "Green3") ?? .systemGreen
//        ]
//        let color = colors[indexPath.row % colors.count]
//        let isFirst = indexPath.row == 0
//        let isLast = indexPath.row == viewModel.numberOfFavorites() - 1
//        
//        cell.accessibilityLabel = "Atividade favorita: \(favorite.name ?? "Atividade desconhecida") no local \(favorite.placeName ?? "Local desconhecido")"
//        cell.isAccessibilityElement = true
//
//
//        cell.configureFavorite(
//            placeName: favorite.placeName ?? "Local desconhecido",
//            activityName: favorite.name ?? "Atividade desconhecida",
//            color: color,
//            isFirst: isFirst,
//            isLast: isLast
//        )
//        
//        cell.selectionStyle = .default
//
//        return cell
//    }
//    
//
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        if tableView.isEditing {
//            viewModel.toggleSelection(at: indexPath.row)
//            tableView.cellForRow(at: indexPath)?.accessoryType = .checkmark
//        } else {
//            tableView.deselectRow(at: indexPath, animated: true)
//            guard let favorite = viewModel.favorite(at: indexPath.row) else { return }
//            navigationItem.backButtonDisplayMode = .minimal
//
//            let detailVC = FavoriteActivityViewController()
//            detailVC.activityName = favorite.name ?? "Atividade"
//            detailVC.outline = favorite.outline ?? "Sem descrição disponível."
//            detailVC.imageName = favorite.image ?? ""
//            detailVC.placeName = favorite.placeName ?? ""
//            navigationController?.pushViewController(detailVC, animated: true)
//        }
//    }
//
//    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
//        if tableView.isEditing {
//            viewModel.toggleSelection(at: indexPath.row)
//            tableView.cellForRow(at: indexPath)?.accessoryType = .none
//        }
//    }
//}
//

import UIKit

class YourFavoritesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let tableView = UITableView()
    private let viewModel = FavoriteViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(named: "White") ?? .systemGroupedBackground
        title = "Suas Atividades Favoritas"
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.backward"),
            style: .plain,
            target: self,
            action: #selector(backToProfile)
        )
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Editar",
            style: .plain,
            target: self,
            action: #selector(editButtonTapped)
        )
        
        navigationItem.rightBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        
        navigationItem.leftBarButtonItem?.accessibilityLabel = "Voltar para o perfil"
        navigationItem.leftBarButtonItem?.isAccessibilityElement = true

        navigationItem.rightBarButtonItem?.accessibilityLabel = "Botão para editar ou excluir atividades favoritas"
        navigationItem.rightBarButtonItem?.isAccessibilityElement = true

        navigationController?.navigationBar.accessibilityLabel = "Barra de navegação com o título Suas Atividades Favoritas"

        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
        viewModel.fetchFavorites()
        tableView.reloadData()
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
        navigationController?.navigationBar.tintColor = .black
    }
    
    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }
    
    private func setupTableView() {
        tableView.allowsMultipleSelectionDuringEditing = true
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false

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
        
        tableView.accessibilityLabel = "Lista de atividades favoritas do usuário"
    }
    
    @objc private func editButtonTapped() {
        let isEditing = tableView.isEditing
        tableView.setEditing(!isEditing, animated: true)
        navigationItem.rightBarButtonItem?.title = isEditing ? "Editar" : "Excluir"

        if isEditing {
            if !viewModel.selectedIndexes.isEmpty {
                let alert = UIAlertController(
                    title: "Excluir Favoritos",
                    message: "Deseja excluir as atividades selecionadas?",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel, handler: { _ in
                    self.viewModel.clearSelection()
                    self.tableView.reloadData()
                }))
                alert.addAction(UIAlertAction(title: "Excluir", style: .destructive, handler: { _ in
                    self.viewModel.deleteSelectedFavorites()
                    self.tableView.reloadData()
                }))
                present(alert, animated: true)
            } else {
                viewModel.clearSelection()
                tableView.reloadData()
            }
        }
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfFavorites()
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

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "VisitCell", for: indexPath) as? VisitCell,
              let favorite = viewModel.favorite(at: indexPath.row) else {
            return UITableViewCell()
        }
        
        if tableView.isEditing {
            cell.accessoryType = viewModel.isSelected(at: indexPath.row) ? .checkmark : .none
        } else {
            cell.accessoryType = .none
        }

        let colors: [UIColor] = [
            UIColor(named: "Blue3") ?? .systemBlue,
            UIColor(named: "Red3") ?? .systemRed,
            UIColor(named: "Yellow3") ?? .systemYellow,
            UIColor(named: "Orange3") ?? .systemOrange,
            UIColor(named: "Green3") ?? .systemGreen
        ]
        let color = colors[indexPath.row % colors.count]
        let isFirst = indexPath.row == 0
        let isLast = indexPath.row == viewModel.numberOfFavorites() - 1
        
    
        let place = favorite.placeName ?? "Local desconhecido"
        let activity = favorite.name ?? "Atividade desconhecida"
        cell.accessibilityLabel = "Atividade favorita \(activity) no \(place)"
        cell.accessibilityTraits = .button

        cell.configureFavorite(
            placeName: place,
            activityName: activity,
            color: color,
            isFirst: isFirst,
            isLast: isLast
        )
        
        cell.selectionStyle = .default

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView.isEditing {
            viewModel.toggleSelection(at: indexPath.row)
            tableView.cellForRow(at: indexPath)?.accessoryType = .checkmark
        } else {
            tableView.deselectRow(at: indexPath, animated: true)
            guard let favorite = viewModel.favorite(at: indexPath.row) else { return }

            let detailVC = FavoriteActivityViewController()
            detailVC.activityName = favorite.name ?? "Atividade"
            detailVC.outline = favorite.outline ?? "Sem descrição disponível."
            detailVC.imageName = favorite.image ?? ""
            detailVC.placeName = favorite.placeName ?? ""
            
            
            let backItem = UIBarButtonItem()
            
            backItem.accessibilityLabel = "Voltar para a lista de atividades favoritas"
            navigationItem.backBarButtonItem = backItem

            navigationController?.pushViewController(detailVC, animated: true)
        }
    }

    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        if tableView.isEditing {
            viewModel.toggleSelection(at: indexPath.row)
            tableView.cellForRow(at: indexPath)?.accessoryType = .none
        }
    }
}
