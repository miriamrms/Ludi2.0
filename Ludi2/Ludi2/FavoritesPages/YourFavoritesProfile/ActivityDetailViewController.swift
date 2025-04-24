//
//  ActivityDetailViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 16/04/25.
//

import UIKit

class ActivityDetailViewController: UIViewController {
    private let activityTitle: String
    private let activitySubtitle: String

    init(activityTitle: String, activitySubtitle: String) {
        self.activityTitle = activityTitle
        self.activitySubtitle = activitySubtitle
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = activityTitle

        let label = UILabel()
        label.text = activitySubtitle
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
}
