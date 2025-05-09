//
//  FavoriteActivityViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 25/04/25.
//

// Tela que cria a tela individual de cada atividade favorita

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

        view.backgroundColor = UIColor(named: "Green2") ?? .systemGroupedBackground
        setupNavigationBar()
        setupViews()
        populateData()
    }

    private func setupNavigationBar() {
        navigationItem.backButtonDisplayMode = .minimal
        navigationItem.title = activityName
    }

    private func setupViews() {
        greenSquareView.backgroundColor = UIColor(named: "Green3") ?? .systemGreen
        greenSquareView.isAccessibilityElement = false
        view.addSubview(greenSquareView)

        activityImageView.contentMode = .scaleAspectFit
        activityImageView.clipsToBounds = true
        activityImageView.isAccessibilityElement = true
        activityImageView.accessibilityLabel = "Imagem ilustrativa da atividade \(activityName)"
        view.addSubview(activityImageView)

        titleLabel.font = FontHelper.roundedFont(weight: .semibold, size: 20)
        titleLabel.textAlignment = .left
        titleLabel.numberOfLines = 0
        titleLabel.isAccessibilityElement = true
        titleLabel.accessibilityLabel = "Título da seção: Como brincar"
        view.addSubview(titleLabel)

        descriptionView.layer.cornerRadius = 12
        descriptionView.backgroundColor = UIColor(named: "White") ?? .white
        descriptionView.layer.shadowColor = UIColor.black.cgColor
        descriptionView.layer.shadowOpacity = 0.1
        descriptionView.layer.borderWidth = 0.5
        descriptionView.layer.borderColor = UIColor(named: "Green3")?.cgColor
        descriptionView.layer.shadowOffset = CGSize(width: 0, height: 2)
        descriptionView.layer.shadowRadius = 4
        descriptionView.isAccessibilityElement = false
        view.addSubview(descriptionView)

        descriptionLabel.font = FontHelper.roundedFont(textStyle: .body)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = UIColor(named: "Black") ?? .black
        descriptionLabel.isAccessibilityElement = true
        descriptionLabel.accessibilityLabel = "Descrição da atividade: \(outline)"
        descriptionView.addSubview(descriptionLabel)

        mapButton.setTitle("Ver no Mapa", for: .normal)
        mapButton.setTitleColor(UIColor(named: "White") ?? .white, for: .normal)
        mapButton.backgroundColor = UIColor(named: "Green3") ?? .systemGreen
        mapButton.titleLabel?.font = FontHelper.roundedFont(weight: .semibold, size: 18)
        mapButton.layer.cornerRadius = 10
        mapButton.addTarget(self, action: #selector(mapButtonTapped), for: .touchUpInside)
        mapButton.isAccessibilityElement = true
        mapButton.accessibilityLabel = "Botão Ver no Mapa. Toca para voltar ao mapa principal"
        view.addSubview(mapButton)
    }

    private func populateData() {
        titleLabel.text = "Como brincar?"
        
        do {
            var attr = try AttributedString(
                markdown: outline,
                options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)
            )
            let customFont = FontHelper.roundedFont(weight: .regular, size: 17)
            attr.font = customFont
            descriptionLabel.attributedText = NSAttributedString(attr)
        } catch {
            // Fallback para texto simples se der erro no parsing do markdown
            descriptionLabel.font = FontHelper.roundedFont(weight: .regular, size: 17)
            descriptionLabel.text = outline
        }


        if !imageName.isEmpty {
            activityImageView.image = UIImage(named: imageName)
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setNavigationBarColor(named: "Green3")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        setNavigationBarColor(named: "Green2")
    }

    private func setNavigationBarColor(named colorName: String) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: colorName) ?? .systemGreen
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        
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
        tabBarController?.selectedIndex = 0
    }

}
