////
////  UsernameViewController.swift
////  Ludi2
////
////  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
////

import UIKit

class UsernameViewController: UIViewController {

    private let viewModel = UsernameViewModel()

    // Título do nome de usuário
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Nome do Responsável"
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.textAlignment = .left
        label.accessibilityLabel = "Título: Nome do responsável"
        return label
    }()

    // TextField para inserir o nome
    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor(named: "Green5")?.cgColor
        textField.layer.cornerRadius = 10
        textField.textColor = UIColor(named: "Green5")
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.accessibilityLabel = "Campo para inserir o nome do responsável pela criança"
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        textField.leftView = paddingView
        textField.leftViewMode = .always
        return textField
    }()

    // Label de erro que aparece quando o nome não é preenchido
    private let nameErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "* Adicione seu nome para avançar"
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = UIColor(named: "Red3") ?? .red
        label.isHidden = true
        label.accessibilityLabel = "Mensagem de erro: adicione seu nome para avançar"
        return label
    }()

    // Título da seção das tags
    private let discoveryLabel: UILabel = {
        let label = UILabel()
        label.text = "Como você conheceu o Ludi?"
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.textAlignment = .left
        label.accessibilityLabel = "Título: Como você conheceu o Ludi?"
        return label
    }()

    // Subtítulo das tags
    private let discoverySubtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Selecione a opção que mais se encaixa"
        label.font = UIFont.systemFont(ofSize: 16)
        label.textAlignment = .left
        label.textColor = UIColor(named: "Black") ?? .darkGray
        label.accessibilityLabel = "Subtítulo: Selecione a opção que mais se encaixa"
        return label
    }()

    // Flow Layout para as tags
    private let discoveryFlowView: FlowLayoutView = {
        let flow = FlowLayoutView()
        flow.accessibilityLabel = "Seleção de como conheceu o Ludi"
        return flow
    }()

    // Botão de exploração
    private let exploreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Comece a Explorar", for: .normal)
        button.backgroundColor = UIColor(named: "Gray3") ?? .lightGray
        button.setTitleColor(UIColor(named: "Green1") ?? .green, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.layer.cornerRadius = 10
        button.isEnabled = false
        button.accessibilityLabel = "Botão Comece a Explorar, inicialmente desativado"
        return button
    }()

    private let tags = ["Pesquisa", "Indicação", "Redes Sociais", "Outros"]
    private var selectedTag: UIButton?

    var onFinish: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Green2") ?? .systemGroupedBackground

        view.addSubview(nameLabel)
        view.addSubview(nameTextField)
        view.addSubview(nameErrorLabel)
        view.addSubview(discoveryLabel)
        view.addSubview(discoverySubtitleLabel)
        view.addSubview(discoveryFlowView)
        view.addSubview(exploreButton)

        setPlaceholderColor(UIColor(named: "Gray3") ?? .lightGray)

        tags.forEach { tag in
            let tagButton = createTagButton(title: tag)
            discoveryFlowView.addSubview(tagButton)
        }

        nameTextField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        exploreButton.addTarget(self, action: #selector(didTapExplore), for: .touchUpInside)
        
        hideKeyboardWhenTappedAround()
        
    }

    // Tamanho e espaçamento responsivo dos componentes
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        let sideMargin: CGFloat = 20

        nameLabel.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.12,
            width: screenWidth - 2 * sideMargin,
            height: 30
        )

        nameTextField.frame = CGRect(
            x: sideMargin,
            y: nameLabel.frame.maxY + 12,
            width: screenWidth - 2 * sideMargin,
            height: 44
        )

        nameErrorLabel.frame = CGRect(
            x: sideMargin,
            y: nameTextField.frame.maxY + 5,
            width: screenWidth - 2 * sideMargin,
            height: 20
        )

        discoveryLabel.frame = CGRect(
            x: sideMargin,
            y: nameErrorLabel.frame.maxY + 30,
            width: screenWidth - 2 * sideMargin,
            height: 30
        )

        discoverySubtitleLabel.frame = CGRect(
            x: sideMargin,
            y: discoveryLabel.frame.maxY + 5,
            width: screenWidth - 2 * sideMargin,
            height: 20
        )

        let flowHeight = discoveryFlowView.intrinsicContentSize.height
        discoveryFlowView.frame = CGRect(
            x: sideMargin,
            y: discoverySubtitleLabel.frame.maxY + 20,
            width: screenWidth - 3 * sideMargin/2,
            height: flowHeight
        )

        exploreButton.frame = CGRect(
            x: sideMargin,
            y: screenHeight * 0.85,
            width: screenWidth - 2 * sideMargin,
            height: 50
        )
    }

    // Design dos botoes
    private func createTagButton(title: String) -> UIButton {
        var config = UIButton.Configuration.plain()
        config.title = title
        config.baseForegroundColor = UIColor(named: "Black") ?? .black
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)

        let button = UIButton(configuration: config)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        button.backgroundColor = UIColor(named: "Orange1") ?? .systemOrange.withAlphaComponent(0.5)
        button.layer.cornerRadius = 22
        button.clipsToBounds = true
        button.addTarget(self, action: #selector(tagTapped(_:)), for: .touchUpInside)
        button.accessibilityLabel = "Tag: \(title)"

        return button
    }

    private func setPlaceholderColor(_ color: UIColor) {
        nameTextField.attributedPlaceholder = NSAttributedString(
            string: "Coloque seu nome",
            attributes: [.foregroundColor: color]
        )
    }

    // O que acontece ao clicar a tag
    @objc private func tagTapped(_ sender: UIButton) {
        if selectedTag == sender {
            sender.backgroundColor = UIColor(named: "Orange1") ?? .systemOrange.withAlphaComponent(0.5)
            selectedTag = nil
            viewModel.updateDiscoverySource("")
        } else {
            discoveryFlowView.subviews.forEach { view in
                if let button = view as? UIButton {
                    button.backgroundColor = UIColor(named: "Orange1") ?? .systemOrange.withAlphaComponent(0.5)
                }
            }
            sender.backgroundColor = UIColor(named: "Orange2") ?? .systemOrange
            selectedTag = sender
            if let text = sender.titleLabel?.text {
                viewModel.updateDiscoverySource(text)
            }
        }
        updateExploreButtonState()
    }

    // Cor do texto do texfield
    @objc private func textFieldDidChange() {
        let name = nameTextField.text ?? ""
        let isEmpty = name.trimmingCharacters(in: .whitespaces).isEmpty

        if isEmpty {
            // Se o campo ficou vazio enquanto o usuário digitava, volta para estado normal
            setPlaceholderColor(UIColor(named: "Gray1") ?? .lightGray)
            nameTextField.textColor = UIColor(named: "Gray1")
            nameErrorLabel.isHidden = false
            nameTextField.layer.borderColor = UIColor(named: "Red3")?.cgColor
        } else {
            // Quando o usuário digita corretamente
            setPlaceholderColor(UIColor(named: "Gray1") ?? .lightGray)
            nameTextField.textColor = UIColor(named: "Green5")
            nameErrorLabel.isHidden = true
            nameTextField.layer.borderColor = UIColor(named: "Green5")?.cgColor
        }

        viewModel.updateUserName(name)
        updateExploreButtonState()
    }

    // Botao de explorar fica clicavél
    private func updateExploreButtonState() {
        if viewModel.canExplore {
            exploreButton.isEnabled = true
            exploreButton.backgroundColor = UIColor(named: "Green5") ?? .systemGreen
            exploreButton.accessibilityLabel = "Botão Comece a Explorar, ativado"
        } else {
            exploreButton.isEnabled = false
            exploreButton.backgroundColor = UIColor(named: "Gray3") ?? .lightGray
            exploreButton.accessibilityLabel = "Botão Comece a Explorar, desativado"
        }
    }

    @objc private func didTapExplore() {
        let name = nameTextField.text ?? ""
        let isEmpty = name.trimmingCharacters(in: .whitespaces).isEmpty

        if isEmpty {
            setPlaceholderColor(UIColor(named: "Red3") ?? .red)
            nameTextField.layer.borderColor = UIColor(named: "Red3")?.cgColor
            nameErrorLabel.isHidden = false
            nameTextField.textColor = UIColor(named: "Red3")
        } else if viewModel.canExplore {
            viewModel.createUser()
            onFinish?()
        }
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
