//
//  FavoriteActivityViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 23/04/25.
//

//import UIKit
//
//class FavoriteActivityViewController: UIViewController {
//
//    var activityTitle: String = ""
//    var activityImage: UIImage?
//    var activityDescription: String = ""
//
//    private let imageView = UIImageView()
//    private let descriptionTitleLabel = UILabel()
//    private let descriptionBox = UILabel()
//    private let mapButton = UIButton()
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = UIColor(named: "GreenLight1") ?? UIColor.systemGroupedBackground
//        setupNavigationBar()
//        setupLayout()
//    }
//
//    private func setupNavigationBar() {
//        title = activityTitle
//        navigationController?.navigationBar.tintColor = UIColor(named: "GreenDark2") ?? .black
//        navigationItem.leftBarButtonItem = UIBarButtonItem(
//            image: UIImage(systemName: "chevron.backward"),
//            style: .plain,
//            target: self,
//            action: #selector(backTapped)
//        )
//    }
//
//    @objc private func backTapped() {
//        navigationController?.popViewController(animated: true)
//    }
//
//    private func setupLayout() {
//        let screenHeight = UIScreen.main.bounds.height
//        let screenWidth = UIScreen.main.bounds.width
//        let isSmallScreen = screenHeight < 700
//        let sideMargin: CGFloat = 20
//
//        // Dinâmicos:
//        let imageTopSpacing: CGFloat = isSmallScreen ? 16 : 32
//        let titleSpacing: CGFloat = isSmallScreen ? 20 : 32
//        let boxTopSpacing: CGFloat = isSmallScreen ? 8 : 12
//        let buttonBottomSpacing: CGFloat = isSmallScreen ? 20 : 30
//
//        // imagem
//        imageView.image = activityImage
//        imageView.contentMode = .scaleAspectFit
//        imageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(imageView)
//
//        // título "Como brincar?"
//        descriptionTitleLabel.text = "Como brincar?"
//        descriptionTitleLabel.font = FontHelper.roundedFont(textStyle: .title3, weight: .semibold)
//        descriptionTitleLabel.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(descriptionTitleLabel)
//
//        // caixa de texto com a descrição
//        descriptionBox.text = activityDescription
//        descriptionBox.numberOfLines = 0
//        descriptionBox.textColor = .label
//        descriptionBox.font = FontHelper.roundedFont(textStyle: .body, weight: .regular)
//        descriptionBox.backgroundColor = .white
//        descriptionBox.layer.cornerRadius = 12
//        descriptionBox.layer.shadowColor = UIColor.black.withAlphaComponent(0.1).cgColor
//        descriptionBox.layer.shadowOpacity = 0.8
//        descriptionBox.layer.shadowOffset = CGSize(width: 0, height: 2)
//        descriptionBox.layer.shadowRadius = 4
//        descriptionBox.clipsToBounds = false
//        descriptionBox.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(descriptionBox)
//
//        // botão
//        var config = UIButton.Configuration.filled()
//        config.title = "Ver no mapa"
//        config.baseBackgroundColor = UIColor(named: "GreenDark2") ?? .black
//        config.baseForegroundColor = .white
//        config.cornerStyle = .large
//        config.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0)
//        mapButton.configuration = config
//        mapButton.titleLabel?.font = FontHelper.roundedFont(textStyle: .headline, weight: .semibold)
//        mapButton.translatesAutoresizingMaskIntoConstraints = false
//        mapButton.addTarget(self, action: #selector(openMap), for: .touchUpInside)
//        view.addSubview(mapButton)
//
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: imageTopSpacing),
//            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            imageView.heightAnchor.constraint(equalToConstant: isSmallScreen ? 100 : 120),
//
//            descriptionTitleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: titleSpacing),
//            descriptionTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
//            descriptionTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),
//
//            descriptionBox.topAnchor.constraint(equalTo: descriptionTitleLabel.bottomAnchor, constant: boxTopSpacing),
//            descriptionBox.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
//            descriptionBox.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),
//
//            mapButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -buttonBottomSpacing),
//            mapButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
//            mapButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),
//            mapButton.heightAnchor.constraint(equalToConstant: 56)
//        ])
//    }
//
//    @objc private func openMap() {
//        let mapVC = ExploreViewController()
//        navigationController?.pushViewController(mapVC, animated: true)
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        tabBarController?.tabBar.isHidden = true
//    }
//
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        tabBarController?.tabBar.isHidden = false
//    }
//
//}
//
//
//
//enum FavoriteActivityType: String, CaseIterable {
//    case caminhada = "Caminhada"
//    case piquenique = "Piquenique"
//    case fotosDivertidas = "Fotos Divertidas"
//    case ciclismo = "Ciclismo"
//    case brincadeirasCriativas = "Brincadeiras Criativas"
//    case relaxamentoJardim = "Relaxamento no Jardim"
//    case atividadePlayground = "Atividade Física no Playground"
//    case playgroundInclusivo = "Visita ao Playground Inclusivo"
//    case exploracaoSensorial = "Exploração Sensorial"
//    
//    var imageName: String {
//        switch self {
//        case .caminhada: return "caminhada_icon"
//        case .piquenique: return "piquenique_icon"
//        case .fotosDivertidas: return "fotos_icon"
//        case .ciclismo: return "bike_icon"
//        case .brincadeirasCriativas: return "criativas_icon"
//        case .relaxamentoJardim: return "jardim_icon"
//        case .atividadePlayground: return "atividade_icon"
//        case .playgroundInclusivo: return "inclusivo_icon"
//        case .exploracaoSensorial: return "sensorial_icon"
//        }
//    }
//    
//    var description: String {
//        switch self {
//        case .caminhada:
//            return "Faça uma caminhada leve com a criança pelo parque, observando a natureza ao redor..."
//        case .piquenique:
//            return "Leve lanches e uma toalha para um momento agradável ao ar livre."
//        case .fotosDivertidas:
//            return "Tire fotos com poses criativas e crie memórias inesquecíveis!"
//        case .ciclismo:
//            return "Leve a criança para um passeio pela ciclovia do parque. Esteja atento ao ritmo dela e faça paradas para descanso, se necessário. Aproveite a oportunidade para ensinar regras básicas de segurança no trânsito."
//        case .brincadeirasCriativas:
//            return "Use elementos naturais para inventar brincadeiras imaginativas."
//        case .relaxamentoJardim:
//            return "Relaxe no jardim, respire fundo e ouça os sons ao redor."
//        case .atividadePlayground:
//            return "Incentive movimentos variados como correr, escalar e pular."
//        case .playgroundInclusivo:
//            return "Explore o playground acessível, respeitando as diferenças."
//        case .exploracaoSensorial:
//            return "Deixe a criança explorar texturas, sons e aromas diferentes."
//        }
//    }
//}

import UIKit

class FavoriteActivityViewController: UIViewController {

    var favoriteActivity: FavoriteActivity?

    private let imageView = UIImageView()
    private let descriptionTitleLabel = UILabel()
    private let descriptionBox = UILabel()
    private let mapButton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "GreenLight1") ?? UIColor.systemGroupedBackground
        setupNavigationBar()
        setupLayout()
        loadActivityData()
    }

    private func setupNavigationBar() {
        title = favoriteActivity?.name ?? "Atividade"
        navigationController?.navigationBar.tintColor = UIColor(named: "GreenDark2") ?? .black
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.backward"),
            style: .plain,
            target: self,
            action: #selector(backTapped)
        )
    }

    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }

    private func loadActivityData() {
        guard let activity = favoriteActivity else { return }

        if let imageName = activity.image {
            imageView.image = UIImage(named: imageName)
        }

        descriptionBox.text = activity.outline ?? "Sem descrição disponível."
    }

    private func setupLayout() {
        let screenHeight = UIScreen.main.bounds.height
        let isSmallScreen = screenHeight < 700
        let sideMargin: CGFloat = 20

        let imageTopSpacing: CGFloat = isSmallScreen ? 16 : 32
        let titleSpacing: CGFloat = isSmallScreen ? 20 : 32
        let boxTopSpacing: CGFloat = isSmallScreen ? 8 : 12
        let buttonBottomSpacing: CGFloat = isSmallScreen ? 20 : 30

        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(imageView)

        descriptionTitleLabel.text = "Como brincar?"
        descriptionTitleLabel.font = FontHelper.roundedFont(textStyle: .title3, weight: .semibold)
        descriptionTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(descriptionTitleLabel)

        descriptionBox.numberOfLines = 0
        descriptionBox.textColor = .label
        descriptionBox.font = FontHelper.roundedFont(textStyle: .body, weight: .regular)
        descriptionBox.backgroundColor = .white
        descriptionBox.layer.cornerRadius = 12
        descriptionBox.layer.shadowColor = UIColor.black.withAlphaComponent(0.1).cgColor
        descriptionBox.layer.shadowOpacity = 0.8
        descriptionBox.layer.shadowOffset = CGSize(width: 0, height: 2)
        descriptionBox.layer.shadowRadius = 4
        descriptionBox.clipsToBounds = false
        descriptionBox.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(descriptionBox)

        var config = UIButton.Configuration.filled()
        config.title = "Ver no mapa"
        config.baseBackgroundColor = UIColor(named: "GreenDark2") ?? .black
        config.baseForegroundColor = .white
        config.cornerStyle = .large
        config.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0)
        mapButton.configuration = config
        mapButton.titleLabel?.font = FontHelper.roundedFont(textStyle: .headline, weight: .semibold)
        mapButton.translatesAutoresizingMaskIntoConstraints = false
        mapButton.addTarget(self, action: #selector(openMap), for: .touchUpInside)
        view.addSubview(mapButton)

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: imageTopSpacing),
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.heightAnchor.constraint(equalToConstant: isSmallScreen ? 100 : 120),

            descriptionTitleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: titleSpacing),
            descriptionTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
            descriptionTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),

            descriptionBox.topAnchor.constraint(equalTo: descriptionTitleLabel.bottomAnchor, constant: boxTopSpacing),
            descriptionBox.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
            descriptionBox.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),

            mapButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -buttonBottomSpacing),
            mapButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: sideMargin),
            mapButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -sideMargin),
            mapButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }

    @objc private func openMap() {
        let mapVC = ExploreViewController()
        navigationController?.pushViewController(mapVC, animated: true)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.tabBar.isHidden = true
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        tabBarController?.tabBar.isHidden = false
    }
}
