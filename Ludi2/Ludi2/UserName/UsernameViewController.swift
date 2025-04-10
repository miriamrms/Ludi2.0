//
//  UsernameViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 08/04/25.
//

import UIKit

class UsernameViewController: UIViewController {

    // create my UsernameViewModel instance and assigning it to viewmodel
    let viewModel = UsernameViewModel()
    
    // Title above the username textfield
    let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Nome do responsável"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()


    // Textfield to add the users name, with slightly rounded border
    let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Coloque seu nome"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    // Title to the preference tags
    let yourChildPreferences: UILabel = {
        let label = UILabel()
        label.text = "Preferências da sua criança"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Subtitle to the preference tags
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
    
    let discoveryTitle: UILabel = {
        let label = UILabel()
        label.text = "Como você conheceu o Ludi?"
        label.font = UIFont.systemFont(ofSize: 22, weight: .medium)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()


    //Setting up the explpore button that will navigate to the next view
    let exploreButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Comece a Explorar"
        config.baseBackgroundColor = .lightGray
        config.baseForegroundColor = .white
        config.cornerStyle = .medium
        
        // Giving an internal margin for my button
        config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 24, bottom: 12, trailing: 24)

        let button = UIButton(configuration: config, primaryAction: nil)
        button.isEnabled = false
        button.translatesAutoresizingMaskIntoConstraints = false
        
        // Making sure the button follow the accessibility guide for its height
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        
        return button
    }()


    // Naming my preference and how the user found the app tags
    let preferences = ["Aprendizagem", "Alimentação", "Físico", "Relaxamento", "Atividades Sensoriais", "Criatividade", "Autonomia", "Natureza", "Interação Social", "Segurança"]
    let discoverySources = ["Rede Social", "Recomendação de amigo", "Indicação de proficionais", "Publicidade"]
    
    // will later set the layout of the preferences and discovery tags, respectively, through this methods
    let preferencesFlowView = FlowLayoutView()
    let discoveryFlowView = FlowLayoutView()
    
    // Prefered activities for the user
    var preferenceButtons: [UIButton] = []
    
    // How the user found the app
    var discoveryButtons: [UIButton] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground

        setupUI()
        
        // Configurate how the button will behave when its conditions are met
        exploreButton.configurationUpdateHandler = { button in
            var config = button.configuration
            config?.baseBackgroundColor = button.isEnabled ? .systemBlue : .lightGray

            // Always use white text, even when the button disabled
            let title = "Comece a Explorar"
            let attributedTitle = AttributedString(title, attributes: AttributeContainer([
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 17, weight: .semibold)
            ]))
            config?.attributedTitle = attributedTitle

            button.configuration = config
        }


    }

    // setupUI function will set up my assets on the view
    func setupUI() {
        
        // the order I insert them is important for its placement in the screen
        view.addSubview(nameLabel)
        view.addSubview(nameTextField)
        view.addSubview(yourChildPreferences)
        view.addSubview(yourChildPreferencesDescription)
        
        // the flow views bellow will define how my tags behave regarding their placement, while the discoveryTitle is the title of how the user discovered the app
        view.addSubview(preferencesFlowView)
        view.addSubview(discoveryTitle)
        view.addSubview(discoveryFlowView)
        
        view.addSubview(exploreButton)

        // Defining the placement of my nameLabel regarding the top (20px), the left (20px) and the right (-20px)
        nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20).isActive = true
        nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
        // Same logic of the nameLabel was repeated here, but I also add a targed so that when the textfield is placed it calls nameChange
        nameTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60).isActive = true
        nameTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        nameTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        nameTextField.addTarget(self, action: #selector(nameChanged(_:)), for: .editingChanged)

        var _: UIButton? = nil
        
        // yourChildPreferences and yourChildPreferencesDescription follows the logic from nameLabel
        yourChildPreferences.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 130).isActive = true
        yourChildPreferences.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        yourChildPreferences.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
        
        yourChildPreferencesDescription.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 160).isActive = true
        yourChildPreferencesDescription.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        yourChildPreferencesDescription.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        preferencesFlowView.translatesAutoresizingMaskIntoConstraints = false
        discoveryFlowView.translatesAutoresizingMaskIntoConstraints = false
        

        // Define how the preferences and discovery tags should be spaced in relation to each other (side by side instead of bellow)
        preferencesFlowView.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 120).isActive = true
        preferencesFlowView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        preferencesFlowView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
        discoveryTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 480).isActive = true
        discoveryTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        discoveryTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true

        discoveryFlowView.topAnchor.constraint(equalTo: preferencesFlowView.bottomAnchor, constant: 125).isActive = true
        discoveryFlowView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        discoveryFlowView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20).isActive = true
        
       
        

        // Makes sure the preferenceTapped and discoveryTapped functions are called when a tag clicked
        for pref in preferences {
            let button = createSelectableButton(title: pref, action: #selector(preferenceTapped(_:)))
            preferenceButtons.append(button)
            preferencesFlowView.addSubview(button)
        }

        for disc in discoverySources {
            let button = createSelectableButton(title: disc, action: #selector(discoveryTapped(_:)))
            discoveryButtons.append(button)
            discoveryFlowView.addSubview(button)
        }

        // Defines my explore button placement
        exploreButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20).isActive = true
        exploreButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true

        
    }

    // nameChanged the func that will define what happens when the user writes their name. When it happens the explore button will be clickable and change colors
    @objc func nameChanged(_ textField: UITextField) {
        viewModel.updateName(textField.text ?? "")
        exploreButton.isEnabled = viewModel.canExplore

        var config = exploreButton.configuration
        config?.baseBackgroundColor = viewModel.canExplore ? .systemBlue : .lightGray
        exploreButton.configuration = config

    }

    // preferenceTapped and discoveryTapped will define the behaviour of the tags (color change) when they are clicked
    @objc func preferenceTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        viewModel.togglePreference(title)

        var config = sender.configuration
        config?.baseBackgroundColor = viewModel.model.preferences.contains(title) ? .systemOrange : .systemGray4
        sender.configuration = config
    }

    @objc func discoveryTapped(_ sender: UIButton) {
        guard let title = sender.titleLabel?.text else { return }
        viewModel.toggleDiscoverySource(title)

        var config = sender.configuration
        config?.baseBackgroundColor = viewModel.model.discoverySources.contains(title) ? .systemOrange : .systemGray4
        sender.configuration = config
    }


    // createSelectableButton creates the overall appearance of the tags (spacing, color, font size)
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

        
        // minimum height and width constraint for the tags
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        button.widthAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true

        return button
    }

}

#Preview {
    UsernameViewController()
}
