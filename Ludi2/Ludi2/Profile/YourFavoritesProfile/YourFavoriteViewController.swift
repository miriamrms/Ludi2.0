//
//  YourFavoriteViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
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
        
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
        viewModel.fetchFavorites() // Atualiza a lista sempre que a tela aparece
        tableView.reloadData()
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
    
    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }
    
    private func setupTableView() {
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
        tableView.separatorStyle = .singleLine
        tableView.backgroundColor = .clear
    }

    
    // MARK: - TableView DataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfFavorites()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "VisitCell", for: indexPath) as? VisitCell,
              let favorite = viewModel.favorite(at: indexPath.row) else {
            return UITableViewCell()
        }

        let colors: [UIColor] = [.systemBlue, .systemRed, .systemYellow, .systemOrange, .systemGreen]
        let color = colors[indexPath.row % colors.count]
        let isFirst = indexPath.row == 0
        let isLast = indexPath.row == viewModel.numberOfFavorites() - 1

        cell.configureFavorite(
            placeName: favorite.placeName ?? "Local desconhecido",
            activityName: favorite.name ?? "Atividade desconhecida",
            color: color,
            isFirst: isFirst,
            isLast: isLast
        )

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard let favorite = viewModel.favorite(at: indexPath.row) else { return }
        navigationItem.backButtonDisplayMode = .minimal

        let detailVC = FavoriteActivityViewController()
        detailVC.activityName = favorite.name ?? "Atividade"
        detailVC.outline = favorite.outline ?? "Sem descrição disponível."
        detailVC.imageName = favorite.image ?? ""

        navigationController?.pushViewController(detailVC, animated: true)
    }


}
