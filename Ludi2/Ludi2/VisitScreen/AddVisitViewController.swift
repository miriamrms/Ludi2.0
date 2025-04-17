//
//  AddVisitViewController.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 16/04/25.
//

import UIKit

class AddVisitViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground // fundo claro ou escuro dependendo do modo
        setupUI()
    }
    
    private func setupUI() {
        let label = UILabel()
        label.text = "Adicionar nova visita"
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        
        view.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
