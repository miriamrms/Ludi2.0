//
//  YourPreferencesViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 16/04/25.
//

// This ViewController creates and sets up my preference screen that is accessible through the profile

import UIKit

class YourPreferencesViewController: UIViewController {

    private let tableView = UITableView()
    private var isEditingFavorites = false
    private var selectedIndexes = Set<IndexPath>()
    
    //mudei aqui
    let profileViewModel = ProfileViewModel()

    // Atividades favoritas armazenadas no ProfileViewModel
    private var favoriteActivities: [(String, String)] {
        return profileViewModel.favorites
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
        
        title = "Atividades Favoritas"

        // Botão de voltar
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.backward"),
            style: .plain,
            target: self,
            action: #selector(backToProfile)
        )

        // Botão de editar
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Editar",
            style: .plain,
            target: self,
            action: #selector(toggleEditingMode)
        )

        // Configura a tabela
        setupTableView()
    }

    // Will ensure my nav bar changes according to the view its in
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
        setupNavigationBarAppearance()
        tableView.reloadData()
    }

    // Sets the overall appearance of the nav bar for this view
    private func setupNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()

        appearance.backgroundColor = UIColor(named: "GreenLight1") ?? .systemGreen
        appearance.titleTextAttributes = [.foregroundColor: UIColor.black]

        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
        navigationController?.navigationBar.tintColor = .black
    }

    // Configurates the table layout
    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.allowsMultipleSelectionDuringEditing = true
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.backgroundColor = .clear


        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    // Alternates the list edition mode
    @objc private func toggleEditingMode() {
        isEditingFavorites.toggle()
        tableView.setEditing(isEditingFavorites, animated: true)
        navigationItem.rightBarButtonItem?.title = isEditingFavorites ? "Remover" : "Editar"

        // Confirms exclusion
        if !isEditingFavorites {
            confirmAndDeleteSelected()
        }
    }

    // Shows the confirmation alert for the delete button
    private func confirmAndDeleteSelected() {
        guard !selectedIndexes.isEmpty else { return }

        let alert = UIAlertController(
            title: "Remover Atividades",
            message: "Tem certeza de que deseja remover as atividades selecionadas dos favoritos?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alert.addAction(UIAlertAction(title: "Remover", style: .destructive, handler: { _ in
            self.deleteSelectedFavorites()
        }))

        present(alert, animated: true)
    }

    // remove the favorites from the model
    private func deleteSelectedFavorites() {
        //mudei aqui
        var currentFavorites = profileViewModel.favorites

        // Remove pelas posições, começando de trás pra frente
        let sortedIndexes = selectedIndexes.sorted { $0.row > $1.row }
        for indexPath in sortedIndexes {
            currentFavorites.remove(at: indexPath.row)
        }
        
        //mudei aqui
        profileViewModel.favorites = currentFavorites
        selectedIndexes.removeAll()
        tableView.reloadData()
    }

    // creates the action for going back to my profile view
    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }
}

extension YourPreferencesViewController: UITableViewDataSource, UITableViewDelegate {
    
    // Retuns the amount of favorite actvities
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favoriteActivities.count
    }

    // Creates the cell for each activity
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let activity = favoriteActivities[indexPath.row]

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = activity.0
        content.secondaryText = activity.1
        cell.contentConfiguration = content

        return cell
    }

    // Details or adds to the seletion details
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditingFavorites {
            selectedIndexes.insert(indexPath)
        } else {
            tableView.deselectRow(at: indexPath, animated: true)
            let activity = favoriteActivities[indexPath.row]
            let detailVC = ActivityDetailViewController(activityTitle: activity.0, activitySubtitle: activity.1)
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }

    // Removes the favortive tag if its deleted
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        if isEditingFavorites {
            selectedIndexes.remove(indexPath)
        }
    }
}
