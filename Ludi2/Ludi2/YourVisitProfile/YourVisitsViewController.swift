//
//  YourVisitsViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 16/04/25.
//

// This ViewController creates and sets up my visits screen that is accessible through the profile

import UIKit

class YourVisitsViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
        
        title = "Suas Visitas"

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.backward"),
            style: .plain,
            target: self,
            action: #selector(backToProfile)
        )
    }

    // Will ensure my nav bar changes according to the view its in
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
    }

    // Sets the overall appearece of the nav bar for this view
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

    // creates the action for going back to my profile view
    @objc private func backToProfile() {
        navigationController?.popViewController(animated: true)
    }
}
