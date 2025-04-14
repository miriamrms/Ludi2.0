////
////  UsernameViewController.swift
////  Ludi2
////
////  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
////

import UIKit

class UsernameViewController: UIViewController {

    // creates my UsernameViewModel instance and assigning it to viewModel
    let viewModel = UsernameViewModel()
   
    var onFinish: (() -> Void)?

    
    // creates up the title for the user name textfield
    let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Nome do responsável"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // creates up the user name textfield itself
    let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Coloque seu nome"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    // creates the written of the warning if the textfield is not filled
    let nameErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "*Preencha para continuar"
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 13)
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // creates the written of the warning if none of the preferece tags are selected
    let preferencesErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "*Selecione ao menos uma preferência"
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 13)
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // creates the written of the warning if none of the discovery tags are selected
    let discoveryErrorLabel: UILabel = {
        let label = UILabel()
        label.text = "*Selecione a opção que mais se encaixa"
        label.textColor = .systemRed
        label.font = .systemFont(ofSize: 13)
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // creates up the title for the Prefence tags
    let yourChildPreferences: UILabel = {
        let label = UILabel()
        label.text = "Preferências da sua criança"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // creates up the descrption for the Prefence tags
    let yourChildPreferencesDescription: UILabel = {
        let label = UILabel()
        label.text = "Selecione o que faria a visita sua e da criança no parque melhor."
        label.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        label.textColor = .label
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // creates up the title for the discovery tags
    let discoveryTitle: UILabel = {
        let label = UILabel()
        label.text = "Como você conheceu o Ludi?"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // creates up the explore button
    let exploreButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Comece a Explorar"
        config.baseBackgroundColor = .lightGray
        config.baseForegroundColor = .white
        config.cornerStyle = .medium
        config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 24, bottom: 12, trailing: 24)

        let button = UIButton(configuration: config, primaryAction: nil)
        button.isEnabled = true // Makes my button always tappable
        button.translatesAutoresizingMaskIntoConstraints = false
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }()

    // Sets up the contents of the preference and discovery tags
    let preferences = ["Aprendizagem", "Alimentação", "Físico", "Relaxamento", "Atividades Sensoriais", "Criatividade", "Autonomia", "Natureza", "Interação Social", "Segurança"]
    let discoverySources = ["Rede Social", "Recomendação de amigo", "Indicação de proficionais", "Publicidade"]

    // Creates my flowview for the preference  and discovery tags, which is an instance of FlowLayoutView
    let preferencesFlowView = FlowLayoutView()
    let discoveryFlowView = FlowLayoutView()

    // declares two arrays that will store the preference and dsicovery buttons
    var preferenceButtons: [UIButton] = []
    var discoveryButtons: [UIButton] = []

    //  method that gets called once when the view controllers view is first loaded into memory
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground

        setupUI()

        exploreButton.addTarget(self, action: #selector(handleExploreTapped), for: .touchUpInside)
    }
    
//    @objc func handleExploreTapped() {
//        let isNameValid = !(viewModel.model.name.isEmpty)
//        let hasPreference = !viewModel.model.preferences.isEmpty
//        let hasDiscovery = !viewModel.model.discoverySources.isEmpty
//
//        nameErrorLabel.isHidden = isNameValid
//        preferencesErrorLabel.isHidden = hasPreference
//        discoveryErrorLabel.isHidden = hasDiscovery
//
//        if !isNameValid {
//            UIAccessibility.post(notification: .announcement, argument: "Por favor, preencha o nome para continuar.")
//        }
//
//        if !hasPreference {
//            UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma preferência.")
//        }
//
//        if !hasDiscovery {
//            UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma forma de como conheceu o Ludi.")
//        }
//
//        if isNameValid && hasPreference && hasDiscovery {
//            
//
//            let tabBarController = MainTabBarController()
//            tabBarController.modalPresentationStyle = .fullScreen
//            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//               let window = windowScene.windows.first {
//                let tabBarController = MainTabBarController()
//                window.rootViewController = tabBarController
//                window.makeKeyAndVisible()
//                onFinish?()
//            }
//            
//
//
//        }
//
//    }

    
    @objc func handleExploreTapped() {
        let isNameValid = !(viewModel.model.name.isEmpty)
        let hasPreference = !viewModel.model.preferences.isEmpty
        let hasDiscovery = !viewModel.model.discoverySources.isEmpty

        nameErrorLabel.isHidden = isNameValid
        preferencesErrorLabel.isHidden = hasPreference
        discoveryErrorLabel.isHidden = hasDiscovery
        UserDefaults.standard.set(viewModel.model.name, forKey: "userName")


        if !isNameValid {
            UIAccessibility.post(notification: .announcement, argument: "Por favor, preencha o nome para continuar.")
        }

        if !hasPreference {
            UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma preferência.")
        }

        if !hasDiscovery {
            UIAccessibility.post(notification: .announcement, argument: "Selecione ao menos uma forma de como conheceu o Ludi.")
        }

        if isNameValid && hasPreference && hasDiscovery {
            // ✅ Save the user name to UsernameViewModel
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



    // Sets up all my user interface elements
    func setupUI() {
        view.addSubview(nameLabel)
        view.addSubview(nameErrorLabel)
        view.addSubview(nameTextField)
        view.addSubview(yourChildPreferences)
        view.addSubview(preferencesErrorLabel)
        view.addSubview(yourChildPreferencesDescription)
        view.addSubview(discoveryErrorLabel)
        view.addSubview(preferencesFlowView)
        view.addSubview(discoveryTitle)
        view.addSubview(discoveryFlowView)
        view.addSubview(exploreButton)

        // Defines where the textfield title will be placed on my srceen
        nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20).isActive = true
        nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
        // Defines where the textfield will be placed on my srceen
        nameTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60).isActive = true
        nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        nameTextField.addTarget(self, action: #selector(nameChanged(_:)), for: .editingChanged)

        // Defines where the red warning will show up for the unfilled textfield
        nameErrorLabel.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 4).isActive = true
        nameErrorLabel.leadingAnchor.constraint(equalTo: nameTextField.leadingAnchor).isActive = true

        // Defines where the preference title will be placed on my srceen
        yourChildPreferences.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 130).isActive = true
        yourChildPreferences.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        yourChildPreferences.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        // Defines where the preference descriprion will be placed on my srceen
        yourChildPreferencesDescription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 160).isActive = true
        yourChildPreferencesDescription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        yourChildPreferencesDescription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        // Makes it so I can define myself the layout of my tags, without the system automatically placing it
        preferencesFlowView.translatesAutoresizingMaskIntoConstraints = false
        discoveryFlowView.translatesAutoresizingMaskIntoConstraints = false

        // Defines where the tags preference will be placed on my srceen
        preferencesFlowView.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 140).isActive = true
        preferencesFlowView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        preferencesFlowView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
        // Defines where the red warning will show up for the unchosen perefences tag
        preferencesErrorLabel.topAnchor.constraint(equalTo: preferencesFlowView.bottomAnchor, constant: -225).isActive = true
        preferencesErrorLabel.leadingAnchor.constraint(equalTo: preferencesFlowView.leadingAnchor).isActive = true

        // Setting up the placement of my discovery tags title
        discoveryTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 480).isActive = true
        discoveryTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        discoveryTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        // Setting up the placement of my discovery tags
        discoveryFlowView.topAnchor.constraint(equalTo: preferencesFlowView.bottomAnchor, constant: 105).isActive = true
        discoveryFlowView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        discoveryFlowView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        // Defines where the red warning will show up for unchosen the discovery tag
        discoveryErrorLabel.topAnchor.constraint(equalTo: discoveryFlowView.bottomAnchor, constant: -120).isActive = true
        discoveryErrorLabel.leadingAnchor.constraint(equalTo: discoveryFlowView.leadingAnchor).isActive = true

        // Inserting the preference buttons for my tags
        for pref in preferences {
            let button = createSelectableButton(title: pref, action: #selector(preferenceTapped(_:)))
            preferenceButtons.append(button)
            preferencesFlowView.addSubview(button)
        }

        // Inserting the preference buttons for my tags
        for disc in discoverySources {
            let button = createSelectableButton(title: disc, action: #selector(discoveryTapped(_:)))
            discoveryButtons.append(button)
            discoveryFlowView.addSubview(button)
        }

        // Setting up the placement of my button that will lead me to the next page
        exploreButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20).isActive = true
        exploreButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    }
    
    // Func that defines if the name was written
    @objc func nameChanged(_ textField: UITextField) {
        viewModel.updateUserName(textField.text ?? "")
        nameErrorLabel.isHidden = !viewModel.model.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        updateExploreButtonColor()
    }


    // Func that defines what happens when I select a preference tag
    @objc func preferenceTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        viewModel.togglePreference(title)

        var config = sender.configuration
        config?.baseBackgroundColor = viewModel.model.preferences.contains(title) ? .systemOrange : .systemGray4
        sender.configuration = config

        preferencesErrorLabel.isHidden = !viewModel.model.preferences.isEmpty
        updateExploreButtonColor()
        
        let announcement = viewModel.model.preferences.contains(title) ? "\(title) selecionado" : "\(title) desmarcado"
                UIAccessibility.post(notification: .announcement, argument: announcement)
    }

    // Func that defines what happens when I select a discovery tag
    @objc func discoveryTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        viewModel.toggleDiscoverySource(title)

        var config = sender.configuration
        config?.baseBackgroundColor = viewModel.model.discoverySources.contains(title) ? .systemOrange : .systemGray4
        sender.configuration = config

        discoveryErrorLabel.isHidden = !viewModel.model.discoverySources.isEmpty
        updateExploreButtonColor()
        
        let announcement = viewModel.model.discoverySources.contains(title) ? "\(title) selecionado" : "\(title) desmarcado"
               UIAccessibility.post(notification: .announcement, argument: announcement)
    }


    // Makes sure my explore button will only change color if all the criteria is met 
    func updateExploreButtonColor() {
        let isReady = viewModel.canExplore
        var config = exploreButton.configuration
        config?.baseBackgroundColor = isReady ? .systemBlue : .lightGray
        exploreButton.configuration = config
    }


    // Func that will create the overall appearence of my tags
    private func createSelectableButton(title: String, action: Selector) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        config.baseBackgroundColor = .systemGray4
        config.baseForegroundColor = .black
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)

        let button = UIButton(configuration: config, primaryAction: nil)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: action, for: .touchUpInside)
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        button.widthAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }
}

#Preview {
    UsernameViewController()
}
