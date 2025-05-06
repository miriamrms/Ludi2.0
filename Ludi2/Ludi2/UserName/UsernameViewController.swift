////
////  UsernameViewController.swift
////  Ludi2
////
////  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
////

import UIKit

class UsernameViewController: UIViewController {

    let nameLabel = UILabel()
    let nameTextField = UITextField()
    let nameErrorLabel = UILabel()
    let discoveryTitle = UILabel()
    let discoverySubtitleLabel = UILabel()
    let discoveryFlowView = FlowLayoutView()
    let exploreButton = UIButton()
    var onFinish: (() -> Void)?

    let discoverySources = ["Rede Social", "Recomendação de amigo", "Indicação de proficionais", "Publicidade"]
    var discoveryButtons: [UIButton] = []

    let viewModel = UsernameViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
        setupUI()

        nameTextField.addTarget(self, action: #selector(nameChanged(_:)), for: .editingChanged)
        exploreButton.addTarget(self, action: #selector(exploreTapped), for: .touchUpInside)
        hideKeyboardWhenTappedAround()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        let sideMargin: CGFloat = 20

        nameLabel.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.10,
            width: screenWidth - 2 * sideMargin,
            height: 30
        )

        nameTextField.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.15,
            width: screenWidth - 2 * sideMargin,
            height: 44
        )

        nameErrorLabel.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.21,
            width: screenWidth - 2 * sideMargin,
            height: 16
        )

        discoveryTitle.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.28,
            width: screenWidth - 2 * sideMargin,
            height: 30
        )

        let flowHeight = discoveryFlowView.intrinsicContentSize.height
        discoveryFlowView.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.36,
            width: screenWidth - 2 * sideMargin,
            height: flowHeight
        )
        
        discoverySubtitleLabel.frame = CGRect(
            x: sideMargin,
            y: discoveryTitle.frame.maxY + 4,
            width: screenWidth - 2 * sideMargin,
            height: 20
        )

        exploreButton.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.85,
            width: screenWidth - 2 * sideMargin,
            height: 50
        )
    }
    
    private func setPlaceholderColor(_ color: UIColor) {
        nameTextField.attributedPlaceholder = NSAttributedString(
            string: "Coloque seu nome",
            attributes: [.foregroundColor: color]
        )
    }


    func setupUI() {
        nameLabel.text = "Nome do responsável"
        nameLabel.font = FontHelper.roundedFont( weight: .medium, size: 22)
        nameLabel.textColor = .label
        view.addSubview(nameLabel)

        setPlaceholderColor(.placeholderText)
        nameTextField.borderStyle = .roundedRect
        nameTextField.layer.borderColor = UIColor.black.cgColor
        nameTextField.layer.borderWidth = 1
        nameTextField.layer.cornerRadius = 8

        view.addSubview(nameTextField)

        nameErrorLabel.text = "*Preencha seu nome para avançar"
        nameErrorLabel.font = FontHelper.roundedFont( weight: .medium, size: 13)
        nameErrorLabel.textColor = .systemRed
        nameErrorLabel.isHidden = true
        view.addSubview(nameErrorLabel)

        discoveryTitle.text = "Como você conheceu o Ludi?"
        discoveryTitle.font = FontHelper.roundedFont( weight: .medium, size: 22)
        discoveryTitle.textColor = .label
        view.addSubview(discoveryTitle)
        
        discoverySubtitleLabel.text = "Selecione a opção que mais se encaixa"
        discoverySubtitleLabel.font = FontHelper.roundedFont(weight: .regular, size: 15)
        discoverySubtitleLabel.textColor = .label
        discoverySubtitleLabel.numberOfLines = 0
        discoverySubtitleLabel.textAlignment = .left
        view.addSubview(discoverySubtitleLabel)


        

        view.addSubview(discoveryFlowView)

        var config = UIButton.Configuration.filled()
        config.title = "Comece a Explorar"
        config.baseBackgroundColor = UIColor(named: "Green5") ?? .systemGray4
        config.baseForegroundColor =  UIColor(named: "White") ?? .white
        config.cornerStyle = .medium
        config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 24, bottom: 12, trailing: 24)
        exploreButton.configuration = config
        view.addSubview(exploreButton)

        for title in discoverySources {
            let button = createSelectableButton(title: title, action: #selector(discoveryTapped(_:)))
            discoveryButtons.append(button)
            discoveryFlowView.addSubview(button)
        }
    }

    func createSelectableButton(title: String, action: Selector) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor =  UIColor(named: "Orange1") ?? .systemGray4
        config.baseForegroundColor =  UIColor(named: "Black") ?? .black
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)

        let button = UIButton(configuration: config)
        button.addTarget(self, action: action, for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = FontHelper.roundedFont(size: 14)
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        button.widthAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }

    // MARK: - Validation

    func isFormValid() -> Bool {
        let nameFilled = !(nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true)
        let hasDiscovery = !viewModel.model.discoverySources.isEmpty
        return nameFilled && hasDiscovery
    }

    func updateExploreButtonState() {
        let valid = isFormValid()
        var config = exploreButton.configuration

        config?.baseBackgroundColor = valid
            ? UIColor.black
            : (UIColor(named: "Green5") ?? .systemGray4)

        config?.baseForegroundColor = UIColor(named: "White") ?? .white

        exploreButton.configuration = config

        // Controla se o botão responde ao toque
        exploreButton.isUserInteractionEnabled = valid

        if valid {
            nameErrorLabel.isHidden = true
        }
    }


    // MARK: - Actions

    @objc func nameChanged(_ textField: UITextField) {
        viewModel.updateUserName(textField.text ?? "")
        
        let nameFilled = !(textField.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true)
        
        if nameFilled {
            nameErrorLabel.isHidden = true
            nameTextField.layer.borderColor = UIColor.black.cgColor
            setPlaceholderColor(.placeholderText)
        } else {
            nameTextField.layer.borderColor = UIColor.systemRed.cgColor
            setPlaceholderColor(.systemRed)
        }
        
        updateExploreButtonState()
    }



    @objc func discoveryTapped(_ sender: UIButton) {
        guard let selectedTitle = sender.titleLabel?.text else { return }

        // Limpa visualmente todos os botões
        for button in discoveryButtons {
            var config = button.configuration
            config?.baseBackgroundColor = UIColor(named: "Orange1") ?? .systemGray4
            button.configuration = config
        }

        // Atualiza o modelo
        viewModel.updateDiscoverySource(selectedTitle)

        // Marca visualmente o botão selecionado
        var config = sender.configuration
        config?.baseBackgroundColor = UIColor(named: "Orange2") ?? .systemOrange
        sender.configuration = config
        updateExploreButtonState()
    }


    @objc func exploreTapped() {
        guard isFormValid() else {
            let nameFilled = !(nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true)
            let hasDiscovery = !viewModel.model.discoverySources.isEmpty

            nameErrorLabel.isHidden = nameFilled

            if nameFilled {
                nameTextField.layer.borderColor = UIColor.black.cgColor
                setPlaceholderColor(.placeholderText)
            } else {
                nameTextField.layer.borderColor = UIColor.systemRed.cgColor
                setPlaceholderColor(.systemRed)
            }

            if !nameFilled {
                UIAccessibility.post(notification: .announcement, argument: "Por favor, preencha seu nome.")
            } else if !hasDiscovery {
                UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma forma de como conheceu o Ludi.")
            }
            return
        }

        // Se tudo estiver válido, segue o fluxo
        viewModel.updateUserName(nameTextField.text ?? "")
        viewModel.createUser()
        onFinish?()
    }

}

extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}


#Preview {
    UsernameViewController()
}
