////
////  UsernameViewController.swift
////  Ludi2
////
////  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
////

import UIKit


class UsernameViewController: UIViewController {

    let viewModel = UsernameViewModel()
    var onFinish: (() -> Void)?

    let scrollView = UIScrollView()
    let contentView = UIView()
    let stackView = UIStackView()

    let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Nome do responsável"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        return label
    }()

    let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Coloque seu nome"
        textField.borderStyle = .roundedRect
        textField.addTarget(nil, action: #selector(nameChanged(_:)), for: .editingChanged)
        return textField
    }()

    let nameErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "*Preencha para continuar"
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 13)
        label.isHidden = true
        return label
    }()

    let discoveryTitle: UILabel = {
        let label = UILabel()
        label.text = "Como você conheceu o Ludi?"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        return label
    }()

    let discoveryErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "*Selecione a opção que mais se encaixa"
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 13)
        label.isHidden = true
        return label
    }()

    let exploreButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Comece a Explorar"
        config.baseBackgroundColor = .lightGray
        config.baseForegroundColor = .white
        config.cornerStyle = .medium
        config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 24, bottom: 12, trailing: 24)
        let button = UIButton(configuration: config)
        button.addTarget(nil, action: #selector(handleExploreTapped), for: .touchUpInside)
        return button
    }()

    let discoverySources = ["Rede Social", "Recomendação de amigo", "Indicação de proficionais", "Publicidade"]
    let discoveryFlowView = FlowLayoutView()

    var discoveryButtons: [UIButton] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen

        setupScrollViewLayout()
        setupUI()

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
    }

    func setupScrollViewLayout() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(stackView)

        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.distribution = .fill

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    func setupUI() {
        let h = UIScreen.main.bounds.height

        func spacer(_ percent: CGFloat) -> UIView {
            let view = UIView()
            view.translatesAutoresizingMaskIntoConstraints = false
            view.heightAnchor.constraint(equalToConstant: h * percent).isActive = true
            return view
        }

        // Layout
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(spacer(0.01))
        stackView.addArrangedSubview(nameTextField)
        stackView.addArrangedSubview(spacer(0.005))
        stackView.addArrangedSubview(nameErrorLabel)
        stackView.addArrangedSubview(spacer(0.03))

        stackView.addArrangedSubview(discoveryTitle)
        stackView.addArrangedSubview(spacer(0.01))
        stackView.addArrangedSubview(discoveryFlowView)
        stackView.addArrangedSubview(spacer(0.005))
        stackView.addArrangedSubview(discoveryErrorLabel)
        stackView.addArrangedSubview(spacer(0.05))

        stackView.addArrangedSubview(exploreButton)

        // Discovery Buttons
        discoveryFlowView.translatesAutoresizingMaskIntoConstraints = false
        for disc in discoverySources {
            let button = createSelectableButton(title: disc, action: #selector(discoveryTapped(_:)))
            discoveryButtons.append(button)
            discoveryFlowView.addSubview(button)
        }
    }

    // MARK: - Actions

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc func nameChanged(_ textField: UITextField) {
        viewModel.updateUserName(textField.text ?? "")
        nameErrorLabel.isHidden = !viewModel.model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        updateExploreButtonColor()
    }

    @objc func discoveryTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        viewModel.toggleDiscoverySource(title)

        var config = sender.configuration
        config?.baseBackgroundColor = viewModel.model.discoverySources.contains(title)
            ? UIColor(named: "OrangeLight2") ?? .systemOrange
            : UIColor(named: "OrangeLight1") ?? .systemGray4
        sender.configuration = config

        discoveryErrorLabel.isHidden = !viewModel.model.discoverySources.isEmpty
        updateExploreButtonColor()

        let announcement = viewModel.model.discoverySources.contains(title) ? "\(title) selecionado" : "\(title) desmarcado"
        UIAccessibility.post(notification: .announcement, argument: announcement)
    }

    @objc func handleExploreTapped() {
        let isNameValid = !(viewModel.model.name.isEmpty)
        let hasDiscovery = !viewModel.model.discoverySources.isEmpty

        nameErrorLabel.isHidden = isNameValid
        discoveryErrorLabel.isHidden = hasDiscovery
        UserDefaults.standard.set(viewModel.model.name, forKey: "userName")

        if !isNameValid {
            UIAccessibility.post(notification: .announcement, argument: "Por favor, preencha o nome para continuar.")
        }
        if !hasDiscovery {
            UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma forma de como conheceu o Ludi.")
        }

        if isNameValid && hasDiscovery {
            viewModel.updateUserName(viewModel.model.name)
            let tabBarController = MainTabBarController()
            tabBarController.modalPresentationStyle = .fullScreen

            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                window.rootViewController = tabBarController
                window.makeKeyAndVisible()
                onFinish?()
            }
        }
    }

    func updateExploreButtonColor() {
        let isReady = viewModel.canExplore
        var config = exploreButton.configuration
        config?.baseBackgroundColor = isReady ? .systemBlue : .lightGray
        exploreButton.configuration = config
    }

    private func createSelectableButton(title: String, action: Selector) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor = UIColor(named: "OrangeLight1") ?? .systemGray4
        config.baseForegroundColor = .black
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)

        let button = UIButton(configuration: config)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: action, for: .touchUpInside)
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }
}

#Preview {
    UsernameViewController()
}
