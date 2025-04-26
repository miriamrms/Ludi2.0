//
//  FavoriteActivityViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

//import UIKit
//
//class FavoriteActivityViewController: UIViewController {
//
//    var activityName: String = ""
//    var outline: String = ""
//    var imageName: String = ""
//
//    private let greenSquareView = RoundedGreenSquareView()
//    private let activityImageView = UIImageView()
//    private let titleLabel = UILabel()
//    private let descriptionLabel = UILabel()
//    private let descriptionView = UIView()
//    private let mapButton = UIButton(type: .system)
//
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//        view.backgroundColor = UIColor(named: "GreenLight2") ?? .systemGroupedBackground
//        setupNavigationBar()
//        setupViews()
//        populateData()
//    }
//
//    private func setupNavigationBar() {
//        navigationItem.backButtonDisplayMode = .minimal
//        navigationItem.title = activityName
//    }
//
//    private func setupViews() {
//        greenSquareView.backgroundColor = UIColor(named: "GreenLight3") ?? .systemGreen
//        view.addSubview(greenSquareView)
//
//        activityImageView.contentMode = .scaleAspectFit
//        activityImageView.clipsToBounds = true
//        view.addSubview(activityImageView)
//
//        titleLabel.font = FontHelper.roundedFont(weight: .semibold, size: 20)
//        titleLabel.textAlignment = .center
//        titleLabel.numberOfLines = 0
//        view.addSubview(titleLabel)
//
//        descriptionView.layer.cornerRadius = 12
//        descriptionView.backgroundColor = .white
//        descriptionView.layer.shadowColor = UIColor.black.cgColor
//        descriptionView.layer.shadowOpacity = 0.1
//        descriptionView.layer.shadowOffset = CGSize(width: 0, height: 2)
//        descriptionView.layer.shadowRadius = 4
//        view.addSubview(descriptionView)
//
//        descriptionLabel.font = FontHelper.roundedFont(textStyle: .body)
//        descriptionLabel.numberOfLines = 0
//        descriptionLabel.textColor = .black
//        descriptionView.addSubview(descriptionLabel)
//
//       
//        mapButton.setTitle("Ver no Mapa", for: .normal)
//        mapButton.setTitleColor(.white, for: .normal)
//        mapButton.backgroundColor = UIColor(named: "GreenLight3") ?? .systemGreen
//        mapButton.titleLabel?.font = FontHelper.roundedFont(weight: .semibold, size: 18)
//        mapButton.layer.cornerRadius = 10
//        mapButton.addTarget(self, action: #selector(mapButtonTapped), for: .touchUpInside)
//        view.addSubview(mapButton)
//    }
//
//    private func populateData() {
//        titleLabel.text = "Como brincar?"
//        descriptionLabel.text = outline
//
//        if !imageName.isEmpty {
//            activityImageView.image = UIImage(named: imageName)
//        }
//    }
//
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        setNavigationBarColor(named: "GreenLight3")
//    }
//
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        setNavigationBarColor(named: "GreenLight2")
//    }
//
//    private func setNavigationBarColor(named colorName: String) {
//        let appearance = UINavigationBarAppearance()
//        appearance.configureWithOpaqueBackground()
//        appearance.backgroundColor = UIColor(named: colorName) ?? .systemGreen
//        appearance.titleTextAttributes = [.foregroundColor: UIColor.black]
//
//        navigationController?.navigationBar.standardAppearance = appearance
//        navigationController?.navigationBar.scrollEdgeAppearance = appearance
//        navigationController?.navigationBar.compactAppearance = appearance
//        navigationController?.navigationBar.tintColor = .black
//    }
//
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//
//        let screenWidth = view.bounds.width
//        let screenHeight = view.bounds.height
//        let isSmallScreen = screenHeight < 700
//        let imageSize: CGFloat = isSmallScreen ? 90 : 120
//
//        let greenSquareHeight = isSmallScreen ? 160 : 200
//
//        greenSquareView.frame = CGRect(
//            x: -3,
//            y: 0,
//            width: Int(screenWidth) + 7,
//            height: greenSquareHeight
//        )
//
//        activityImageView.frame = CGRect(
//            x: (screenWidth - imageSize) / 2,
//            y: greenSquareView.frame.maxY - imageSize / 2,
//            width: imageSize,
//            height: imageSize
//        )
//
//        titleLabel.frame = CGRect(
//            x: 20,
//            y: activityImageView.frame.maxY + 16,
//            width: screenWidth - 40,
//            height: 28
//        )
//
//        let descriptionMaxWidth = screenWidth - 40 - 32
//        let descriptionMaxSize = CGSize(width: descriptionMaxWidth, height: .greatestFiniteMagnitude)
//        let descriptionTextHeight = descriptionLabel.sizeThatFits(descriptionMaxSize).height
//
//        let descriptionTotalHeight = descriptionTextHeight + 32 
//
//        descriptionView.frame = CGRect(
//            x: 20,
//            y: titleLabel.frame.maxY + 12,
//            width: screenWidth - 40,
//            height: descriptionTotalHeight
//        )
//
//        descriptionLabel.frame = CGRect(
//            x: 16,
//            y: 16,
//            width: descriptionView.bounds.width - 32,
//            height: descriptionTextHeight
//        )
//        
//        mapButton.frame = CGRect(
//            x: 20,
//            y: screenHeight * 0.75,
//            width: view.bounds.width - 40,
//            height: 50
//        )
//
//    }
//    
//    @objc private func mapButtonTapped() {
//        let exploreVC = ExploreViewController()
//
//        // Aqui você precisa passar o nome da atividade favorita para o mapa saber qual pin focar
//        exploreVC.focusedActivityName = activityName
//
//        navigationController?.pushViewController(exploreVC, animated: true)
//    }
//
//}


import UIKit

class FavoriteActivityViewController: UIViewController {

    var activityName: String = ""
    var outline: String = ""
    var imageName: String = ""
    var placeName: String = ""

    private let greenSquareView = RoundedGreenSquareView()
    private let activityImageView = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let descriptionView = UIView()
    private let mapButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(named: "GreenLight2") ?? .systemGroupedBackground
        setupNavigationBar()
        setupViews()
        populateData()
    }

    private func setupNavigationBar() {
        navigationItem.backButtonDisplayMode = .minimal
        navigationItem.title = activityName
    }

    private func setupViews() {
        greenSquareView.backgroundColor = UIColor(named: "GreenLight3") ?? .systemGreen
        view.addSubview(greenSquareView)

        activityImageView.contentMode = .scaleAspectFit
        activityImageView.clipsToBounds = true
        view.addSubview(activityImageView)

        titleLabel.font = FontHelper.roundedFont(weight: .semibold, size: 20)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        view.addSubview(titleLabel)

        descriptionView.layer.cornerRadius = 12
        descriptionView.backgroundColor = .white
        descriptionView.layer.shadowColor = UIColor.black.cgColor
        descriptionView.layer.shadowOpacity = 0.1
        descriptionView.layer.shadowOffset = CGSize(width: 0, height: 2)
        descriptionView.layer.shadowRadius = 4
        view.addSubview(descriptionView)

        descriptionLabel.font = FontHelper.roundedFont(textStyle: .body)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .black
        descriptionView.addSubview(descriptionLabel)

        mapButton.setTitle("Ver no Mapa", for: .normal)
        mapButton.setTitleColor(.white, for: .normal)
        mapButton.backgroundColor = UIColor(named: "GreenLight3") ?? .systemGreen
        mapButton.titleLabel?.font = FontHelper.roundedFont(weight: .semibold, size: 18)
        mapButton.layer.cornerRadius = 10
        mapButton.addTarget(self, action: #selector(mapButtonTapped), for: .touchUpInside)
        view.addSubview(mapButton)
    }

    private func populateData() {
        titleLabel.text = "Como brincar?"
        descriptionLabel.text = outline

        if !imageName.isEmpty {
            activityImageView.image = UIImage(named: imageName)
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setNavigationBarColor(named: "GreenLight3")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        setNavigationBarColor(named: "GreenLight2")
    }

    private func setNavigationBarColor(named colorName: String) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: colorName) ?? .systemGreen
        appearance.titleTextAttributes = [.foregroundColor: UIColor.black]

        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
        navigationController?.navigationBar.tintColor = .black
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let screenWidth = view.bounds.width
        let screenHeight = view.bounds.height
        let isSmallScreen = screenHeight < 700
        let imageSize: CGFloat = isSmallScreen ? 90 : 120

        let greenSquareHeight = isSmallScreen ? 160 : 200

        greenSquareView.frame = CGRect(
            x: -3,
            y: 0,
            width: screenWidth + 6,
            height: CGFloat(greenSquareHeight)
        )

        activityImageView.frame = CGRect(
            x: (screenWidth - imageSize) / 2,
            y: greenSquareView.frame.maxY - imageSize / 2,
            width: imageSize,
            height: imageSize
        )

        titleLabel.frame = CGRect(
            x: 20,
            y: activityImageView.frame.maxY + 16,
            width: screenWidth - 40,
            height: 28
        )

        let descriptionMaxWidth = screenWidth - 40 - 32
        let descriptionMaxSize = CGSize(width: descriptionMaxWidth, height: .greatestFiniteMagnitude)
        let descriptionTextHeight = descriptionLabel.sizeThatFits(descriptionMaxSize).height
        let descriptionTotalHeight = descriptionTextHeight + 32

        descriptionView.frame = CGRect(
            x: 20,
            y: titleLabel.frame.maxY + 12,
            width: screenWidth - 40,
            height: descriptionTotalHeight
        )

        descriptionLabel.frame = CGRect(
            x: 16,
            y: 16,
            width: descriptionView.bounds.width - 32,
            height: descriptionTextHeight
        )

        mapButton.frame = CGRect(
            x: 20,
            y: screenHeight * 0.75,
            width: view.bounds.width - 40,
            height: 50
        )
    }

    @objc private func mapButtonTapped() {
        let exploreVC = ExploreViewController()
        exploreVC.focusedActivityName = placeName
        navigationController?.pushViewController(exploreVC, animated: true)
    }
}
