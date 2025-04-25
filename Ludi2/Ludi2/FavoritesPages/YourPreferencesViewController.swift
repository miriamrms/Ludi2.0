//
//  YourPreferencesViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 16/04/25.
//

// This ViewController creates and sets up my preference screen that is accessible through the profile

import UIKit
import CoreData

class YourPreferencesViewController: UIViewController {

    private let tableView = UITableView()
    private var isEditingFavorites = false
    private var selectedIndexes = Set<IndexPath>()

    private var favoriteActivities: [FavoriteActivity] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
        title = "Atividades Favoritas"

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
            action: #selector(toggleEditingMode)
        )

        setupTableView()
        fetchFavorites()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
        fetchFavorites()
    }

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

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.allowsMultipleSelectionDuringEditing = true
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.backgroundColor = .clear

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func fetchFavorites() {
        let request: NSFetchRequest<FavoriteActivity> = FavoriteActivity.fetchRequest()

        do {
            favoriteActivities = try CoreDataManager.shared.context.fetch(request)
            tableView.reloadData()
        } catch {
            print("Erro ao buscar favoritos: \(error)")
        }
    }

    @objc private func toggleEditingMode() {
        isEditingFavorites.toggle()
        tableView.setEditing(isEditingFavorites, animated: true)
        navigationItem.rightBarButtonItem?.title = isEditingFavorites ? "Remover" : "Editar"

        if !isEditingFavorites {
            confirmAndDeleteSelected()
        }
    }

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

    private func deleteSelectedFavorites() {
        let context = CoreDataManager.shared.context

        let sortedIndexes = selectedIndexes.sorted { $0.row > $1.row }

        for indexPath in sortedIndexes {
            let activity = favoriteActivities[indexPath.row]
            context.delete(activity)
        }

        do {
            try context.save()
            selectedIndexes.removeAll()
            fetchFavorites()
        } catch {
            print("Erro ao deletar favoritos: \(error)")
        }
    }

    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }
}

// MARK: - UITableViewDataSource & Delegate
extension YourPreferencesViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favoriteActivities.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let activity = favoriteActivities[indexPath.row]

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = activity.name
        content.secondaryText = activity.outline
        cell.contentConfiguration = content

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if isEditingFavorites {
            selectedIndexes.insert(indexPath)
        } else {
            tableView.deselectRow(at: indexPath, animated: true)
            let selectedActivity = favoriteActivities[indexPath.row]
            let detailVC = FavoriteActivityViewController()
            detailVC.favoriteActivity = selectedActivity
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }

    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        if isEditingFavorites {
            selectedIndexes.remove(indexPath)
        }
    }
}
