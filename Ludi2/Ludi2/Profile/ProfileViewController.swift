//
//  ProfileViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

// This ViewController creates and sets up my profile screen

import UIKit
import AVFoundation
import Photos
import CoreData

class ProfileViewController: UIViewController {
    
    // Here I declare all my constansts and variables that will be used through this code
    
    let profileViewModel = ProfileViewModel()
    private let visitViewModel = VisitViewModel()
    let favoriteViewModel = FavoriteViewModel()
    
    private let greenSquareView = RoundedGreenSquareView()
    private let profileImageView = UIImageView()
    private let imagePicker = UIImagePickerController()
    
    let userModel = UserModel()
    var userName: String = ""
    
    private var visits = [(String, String, String)]()
    private var favorites = [(String, String)]()
    
    private let visitsStack = UIStackView()
    private let favoritesStack = UIStackView()
    private let nameLabel = UILabel()
    private let visitsTitleLabel = UILabel()
    private let favoritesTitleLabel = UILabel()
    
    
    private let visitsHeaderView = UIView()
    private let visitsTitleLabelWithArrow = UILabel()
    private let visitsArrowImageView = UIImageView()
    
    private let favoritesHeaderView = UIView()
    private let favoritesTitleLabelWithArrow = UILabel()
    private let favoritesArrowImageView = UIImageView()

    private let cardColors: [UIColor] = [
        UIColor(named: "Blue3")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .systemBlue,
        UIColor(named: "Yellow2")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .systemYellow,
        UIColor(named: "Red2")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .systemRed,
        UIColor(named: "Orange3")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .systemOrange
    ]

    // Loading my view and calling some functions that will compose my profile
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        // Setting the background to my personalised color
        view.backgroundColor = UIColor(named: "Green2") ?? .systemGreen
        setupNavigationBar()
        setupNavigationBarAppearance()
        
        setupProfileImageView()
        imagePicker.delegate = self
        
        // Adding my subviews
        view.addSubview(greenSquareView)
        view.addSubview(nameLabel)
        view.addSubview(profileImageView)
        
        view.addSubview(visitsTitleLabel)
        view.addSubview(visitsStack)
        
        view.addSubview(favoritesTitleLabel)
        view.addSubview(favoritesStack)
        
        
        setupNameLabel()
        setupGreenSquareContent()
        renderCards()
    }
    
    // Setting up the title and the button in my nav bar
    private func setupNavigationBar() {
        navigationItem.title = "Perfil"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Editar",
            style: .plain,
            target: self,
            action: #selector(editNameTapped)
            
        )
        navigationItem.rightBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black
        navigationItem.titleView?.accessibilityLabel = "Título da tela: Perfil"
        navigationItem.rightBarButtonItem?.accessibilityLabel = "Botão para editar o nome do perfil"

    }
    
    // Making my name change when I use the edit button
    @objc private func editNameTapped() {
        let alert = UIAlertController(title: "Editar Nome", message: "Digite seu novo nome", preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Novo nome"
        }
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        alert.addAction(UIAlertAction(title: "Salvar", style: .default) { [weak self] _ in
            guard let self = self, let newName = alert.textFields?.first?.text, !newName.isEmpty else { return }
            
            profileViewModel.updateUserName(name: newName)
            nameLabel.text = newName
            nameLabel.accessibilityLabel = newName
        })
        present(alert, animated: true)
    }
    
    // Personalizing the appearance of my nav bar
    private func setupNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: "Green1") ?? .systemGreen
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.leftBarButtonItem?.tintColor = UIColor(named: "Black") ?? .black


        
        navigationController?.navigationBar.prefersLargeTitles = false
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance
        navigationController?.navigationBar.tintColor = .black
    }
    
    
    
    // Organizing the layout and frame of my components in my view
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        let sideMargin: CGFloat = 20
        let isSmallScreen = screenHeight < 700
        let profileImageSize = screenWidth * (isSmallScreen ? 0.17 : 0.3)
        let topOffset: CGFloat = isSmallScreen ? 80 : 110
        
        // Frame da imagem
        profileImageView.frame = CGRect(
            x: (screenWidth - profileImageSize) / 2,
            y: topOffset,
            width: profileImageSize,
            height: profileImageSize
        )
        profileImageView.layer.cornerRadius = profileImageSize / 2
        
        // Frame do nome
        nameLabel.frame = CGRect(
            x: sideMargin,
            y: profileImageView.frame.maxY + 2,
            width: screenWidth - 2 * sideMargin,
            height: screenHeight * 0.04
        )
        
        // greenSquareView deve vir depois da label
        greenSquareView.frame = CGRect(
            x: -2,
            y: profileImageView.frame.minY - 60,
            width: screenWidth + 4,
            height: profileImageView.frame.height + nameLabel.frame.height + 60
        )
        
        // Radius of the user image circle
        profileImageView.backgroundColor = UIColor(named: "Green2") ?? .systemGreen
        profileImageView.layer.cornerRadius = profileImageSize / 2
        
        // Position and height of the user name based of the image size for propotion
        nameLabel.frame = CGRect(
            x: sideMargin,
            y: profileImageView.frame.maxY + (isSmallScreen ? 2 : 2),
            width: screenWidth - 2 * sideMargin,
            height: screenHeight * 0.04
        )
        
        // Position and height of the Visits title based of the image size for propotion
        visitsTitleLabel.frame = CGRect(
            x: sideMargin,
            y: greenSquareView.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 24
        )
        
        // Position and height of the Favorites title based of the image size for propotion
        favoritesTitleLabel.frame = CGRect(
            x: sideMargin,
            y: visitsStack.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 24
        )
        
        // The green square that will contain my visits cards, as well as make it clickable and create the little arrow
        visitsHeaderView.frame = CGRect(
            x: sideMargin,
            y: greenSquareView.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 30
        )
        visitsTitleLabelWithArrow.frame = CGRect(x: 0, y: 0, width: visitsHeaderView.frame.width - 30, height: 30)
        visitsArrowImageView.frame = CGRect(x: visitsHeaderView.frame.width - 20, y: 7, width: 16, height: 16)
        
        visitsStack.frame = CGRect(
            x: sideMargin,
            y: visitsHeaderView.frame.maxY + 8,
            width: screenWidth - 2 * sideMargin,
            height: 120
        )
        
        // The green square that will contain my favorites cards, as well as make it clickable and create the little arrow
        favoritesHeaderView.frame = CGRect(
            x: sideMargin,
            y: visitsStack.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 30
        )
        favoritesTitleLabelWithArrow.frame = CGRect(x: 0, y: 0, width: favoritesHeaderView.frame.width - 30, height: 30)
        favoritesArrowImageView.frame = CGRect(x: favoritesHeaderView.frame.width - 20, y: 7, width: 16, height: 16)
        
        favoritesStack.frame = CGRect(
            x: sideMargin,
            y: favoritesHeaderView.frame.maxY + 8,
            width: screenWidth - 2 * sideMargin,
            height: 130
        )
        
        
    }
    
    // Setting up the profile place holder image and definitng the type of interaction (on tap)
    private func setupProfileImageView() {
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.layer.cornerRadius = 85
        profileImageView.clipsToBounds = true
        profileImageView.isUserInteractionEnabled = true
        profileImageView.tintColor = UIColor(named: "Green1") ?? .green
        profileImageView.isAccessibilityElement = true
        profileImageView.accessibilityTraits = [.button, .image]
        profileImageView.accessibilityLabel = "Imagem de perfil do usuário. Toque duas vezes para alterar a foto"


        
        profileImageView.image = profileViewModel.getProfileImage()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(profileImageTapped))
        profileImageView.addGestureRecognizer(tapGesture)
    }
    
    // Make sure I ask for permission to access camera and photos
    @objc private func profileImageTapped() {
        checkPermissionsAndPresentOptions()
    }
    
    private func checkPermissionsAndPresentOptions() {
        AVCaptureDevice.requestAccess(for: .video) { grantedCamera in
            PHPhotoLibrary.requestAuthorization { status in
                DispatchQueue.main.async {
                    if grantedCamera && status == .authorized {
                        self.showImageSourceOptions()
                    } else {
                        self.showPermissionAlert()
                    }
                }
            }
        }
    }
    
    // Gives the option of using the camera to add a picture or select from you photos
    private func showImageSourceOptions() {
        let alert = UIAlertController(title: "Foto de Perfil", message: "Escolha uma opção", preferredStyle: .actionSheet)
        
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            alert.addAction(UIAlertAction(title: "Tirar foto", style: .default) { _ in
                self.presentImagePicker(sourceType: .camera)
            })
        }
        
        alert.addAction(UIAlertAction(title: "Escolher da galeria", style: .default) { _ in
            self.presentImagePicker(sourceType: .photoLibrary)
        })
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        
        present(alert, animated: true)
    }
    
    private func presentImagePicker(sourceType: UIImagePickerController.SourceType) {
        imagePicker.sourceType = sourceType
        present(imagePicker, animated: true)
    }
    
    // Sets up the permition alert itself
    private func showPermissionAlert() {
        let alert = UIAlertController(
            title: "Permissões necessárias",
            message: "Conceda acesso à câmera e às fotos nas configurações para mudar sua foto de perfil.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Abrir Ajustes", style: .default) { _ in
            guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else { return }
            UIApplication.shared.open(settingsURL)
        })
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
    
    // Setts up the user name on the screen
    private func setupNameLabel() {
        nameLabel.font = FontHelper.roundedFont(weight: .semibold, size: 20)
        nameLabel.textColor = .label
        nameLabel.textAlignment = .center
        nameLabel.adjustsFontForContentSizeCategory = true
        nameLabel.numberOfLines = 0
        nameLabel.accessibilityLabel = "Nome do usuário: \(nameLabel.text ?? "")"

        
        nameLabel.text = profileViewModel.getUserName()
        nameLabel.accessibilityLabel = nameLabel.text
    }
    
    // Sets up whats in the green square
    private func setupGreenSquareContent() {
        
        visitsTitleLabelWithArrow.text = "Suas visitas"
        visitsTitleLabelWithArrow.font = FontHelper.roundedFont(weight: .semibold, size: 20)
        
        visitsArrowImageView.image = UIImage(systemName: "chevron.right")
        visitsArrowImageView.tintColor = UIColor(named: "Black") ?? .black
        visitsArrowImageView.contentMode = .scaleAspectFit
        
        visitsHeaderView.addSubview(visitsTitleLabelWithArrow)
        visitsHeaderView.addSubview(visitsArrowImageView)
        visitsHeaderView.isUserInteractionEnabled = true
        let tapVisits = UITapGestureRecognizer(target: self, action: #selector(openVisits))
        visitsHeaderView.addGestureRecognizer(tapVisits)
        
        visitsTitleLabelWithArrow.accessibilityLabel = "Seção de visitas do usuário"
        visitsHeaderView.accessibilityLabel = "Botão para visualizar visitas agendadas"

        
        favoritesTitleLabelWithArrow.text = "Atividades favoritas"
        favoritesTitleLabelWithArrow.font = FontHelper.roundedFont(weight: .semibold, size: 20)
        
        favoritesArrowImageView.image = UIImage(systemName: "chevron.right")
        favoritesArrowImageView.tintColor = UIColor(named: "Black") ?? .black
        favoritesArrowImageView.contentMode = .scaleAspectFit
        
        favoritesHeaderView.addSubview(favoritesTitleLabelWithArrow)
        favoritesHeaderView.addSubview(favoritesArrowImageView)
        favoritesHeaderView.isUserInteractionEnabled = true
        let tapFavorites = UITapGestureRecognizer(target: self, action: #selector(openFavorites))
        favoritesHeaderView.addGestureRecognizer(tapFavorites)
        
        favoritesTitleLabelWithArrow.accessibilityLabel = "Seção de atividades favoritas do usuário"
        favoritesHeaderView.accessibilityLabel = "Botão para visualizar atividades favoritas"

        
        visitsStack.axis = .horizontal
        visitsStack.spacing = 10
        visitsStack.distribution = .fillEqually
        
        favoritesStack.axis = .horizontal
        favoritesStack.spacing = 10
        favoritesStack.distribution = .fillEqually
        
        visitsStack.accessibilityLabel = "Lista horizontal com visitas do usuário"
        favoritesStack.accessibilityLabel = "Lista horizontal com atividades favoritas do usuário"

        
        view.addSubview(visitsHeaderView)
        view.addSubview(favoritesHeaderView)
    }
    
    
    // navigate to the visits view
    @objc private func openVisits() {
        let vc = YourVisitsViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // navigate to the favorite view
    @objc private func openFavorites() {
        let vc = YourFavoritesViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    
    // Create cards to add to the favorite and visitis boxes
    private func renderCards() {
        favoritesStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        // VISITS USING VIEWMODEL
        visitsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        favoriteViewModel.fetchFavorites()
        
        
        if visitViewModel.numberOfVisits() == 0 {
            visitsStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem visitas agendadas"))
        } else {
            let visitsContainer = makeVisitsSection()
            visitsStack.addArrangedSubview(visitsContainer)
        }
        
        
        // FAVORITES FROM CORE DATA
        let context = CoreDataManager.shared.context
        let request: NSFetchRequest<FavoriteActivity> = FavoriteActivity.fetchRequest()
        
        do {
            let activities = try context.fetch(request)
            let favoritesFromCoreData = activities.compactMap { activity -> (String, String)? in
                guard let name = activity.name, let outline = activity.outline else { return nil }
                return (name, outline)
            }
            
            self.favorites = favoritesFromCoreData
            
            if favoritesFromCoreData.isEmpty {
                favoritesStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem atividades favoritadas"))
            } else {
                favoritesStack.addArrangedSubview(makeFavoritesSection())
            }
        } catch {
            print("Erro ao buscar favoritos: \(error.localizedDescription)")
        }
    }
    
    // Empty label for whern the user selected nothing yet
    private func makeEmptyLabel(text: String) -> UIView {
        let container = RoundedGreenSquareView()
            container.translatesAutoresizingMaskIntoConstraints = false
            let label = UILabel()
            label.text = text
            label.font = FontHelper.roundedFont(textStyle: .body)
            label.textAlignment = .center
            label.textColor = UIColor(named: "Green4")
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false

            container.addSubview(label)

            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: container.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                label.leadingAnchor.constraint(greaterThanOrEqualTo: container.leadingAnchor, constant: 12),
                label.trailingAnchor.constraint(lessThanOrEqualTo: container.trailingAnchor, constant: -12)
            ])

            return container
    }
    
    private func makeVisitsSection() -> UIView {
        let container = RoundedGreenSquareView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.heightAnchor.constraint(equalToConstant: 110).isActive = true
        
        // Scroll View
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true
        scrollView.alwaysBounceVertical = false
        scrollView.isScrollEnabled = true
        scrollView.isDirectionalLockEnabled = true
        
        container.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: container.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
        
        // Stack View dentro do ScrollView
        let cardsStack = UIStackView()
        cardsStack.axis = .horizontal
        cardsStack.alignment = .center
        cardsStack.distribution = .equalSpacing
        cardsStack.spacing = 12
        cardsStack.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(cardsStack)
        
        NSLayoutConstraint.activate([
            cardsStack.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor),
            cardsStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 12),
            cardsStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -12),
            cardsStack.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
        
        let visitCount = visitViewModel.numberOfVisits()
        let now = Date()
        
        for index in 0..<visitCount {
            if let (day, date, month) = visitViewModel.formattedVisitAbbreviated(at: index),
               let visit = visitViewModel.visit(at: index),
               let visitDate = visit.date {
                
                let isPast = visitDate < Calendar.current.startOfDay(for: now)
                let color: UIColor = isPast ? .systemGray : cardColors[index % cardColors.count]
                
                let card = makeVisitCard(day: day, date: date, month: month, color: color, index: index)
                cardsStack.addArrangedSubview(card)
            }
        }
        
        return container
    }
    
    // Cria a secçao de favoritos
    private func makeFavoritesSection() -> UIView {
        let container = RoundedGreenSquareView()
        container.translatesAutoresizingMaskIntoConstraints = false
        container.heightAnchor.constraint(equalToConstant: 130).isActive = true
        
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true
        scrollView.alwaysBounceVertical = false
        scrollView.isDirectionalLockEnabled = true
        
        container.addSubview(scrollView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: container.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
        
        let cardsStack = UIStackView()
        cardsStack.axis = .horizontal
        cardsStack.alignment = .center
        cardsStack.distribution = .equalSpacing
        cardsStack.spacing = 12
        cardsStack.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(cardsStack)
        
        NSLayoutConstraint.activate([
            cardsStack.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor),
            cardsStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 12),
            cardsStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -12),
            cardsStack.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
        
        let favoriteCount = favoriteViewModel.numberOfFavorites()
        for index in 0..<favoriteCount {
            if let formatted = favoriteViewModel.formattedFavorite(at: index) {
                let card = makeFavoriteCard(title: formatted.placeName, subtitle: formatted.activityName)
                cardsStack.addArrangedSubview(card)
            }
        }
        
        
        return container
    }
    
    
    
    // Cria o setup do card de visita
    private func makeVisitCard(day: String, date: String, month: String, color: UIColor, index: Int) -> UIView {
        let card = UIView()
        card.translatesAutoresizingMaskIntoConstraints = false
        card.backgroundColor = color
        card.layer.cornerRadius = 12
        card.layer.masksToBounds = true
        
        // Labels
        let dayLabel = UILabel()
        dayLabel.text = day
        dayLabel.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        dayLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        dayLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let dateLabel = UILabel()
        dateLabel.text = date
        dateLabel.font = UIFont.boldSystemFont(ofSize: 22)
        dateLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let monthLabel = UILabel()
        monthLabel.text = month
        monthLabel.font = UIFont.systemFont(ofSize: 13)
        monthLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        monthLabel.translatesAutoresizingMaskIntoConstraints = false
        
        // Add to card
        card.addSubview(dayLabel)
        card.addSubview(dateLabel)
        card.addSubview(monthLabel)
        
        NSLayoutConstraint.activate([
            card.widthAnchor.constraint(equalToConstant: 73),
            card.heightAnchor.constraint(equalToConstant: 92),
            
            dateLabel.centerYAnchor.constraint(equalTo: card.centerYAnchor),
            dateLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            
            dayLabel.bottomAnchor.constraint(equalTo: dateLabel.topAnchor, constant: -6),
            dayLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            
            monthLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 6),
            monthLabel.centerXAnchor.constraint(equalTo: card.centerXAnchor)
        ])
        
        // Gesture
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(visitCardTapped(_:)))
        card.addGestureRecognizer(tapGesture)
        card.isUserInteractionEnabled = true
        card.tag = index

        // Label de leitura de Data comppleta
        if let visit = visitViewModel.visit(at: index),
           let visitDate = visit.date {
            let (fullDay, fullDate, fullMonth) = VisitViewModel.formatDateComponents(from: visitDate, abbreviated: false)
            card.isAccessibilityElement = true
            card.accessibilityLabel = "Visita agendada para \(fullDay), dia \(fullDate) de \(fullMonth)"
        }
        
        return card
    }
    
    // Açao ao clicar numa visita
    @objc private func visitCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let cardView = gesture.view else { return }
        let index = cardView.tag
        
        guard let visit = visitViewModel.visit(at: index) else { return }
        
        let editVC = EditVisitViewController(visitSelected: visit)
        editVC.visit = visit
        
        navigationItem.backButtonDisplayMode = .minimal
        navigationController?.pushViewController(editVC, animated: true)
    }
    
    
    
    // Creating the set up of the favorite card
    private func makeFavoriteCard(title: String, subtitle: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = FontHelper.roundedFont(weight: .bold, size: 20)
        titleLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2
        titleLabel.lineBreakMode = .byWordWrapping
        
        let subtitleLabel = UILabel()
        subtitleLabel.text = subtitle
        subtitleLabel.font = FontHelper.roundedFont(weight: .semibold, size: 16)
        subtitleLabel.textColor = UIColor(named: "Black")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .black
        subtitleLabel.textAlignment = .center
        subtitleLabel.numberOfLines = 2
        subtitleLabel.lineBreakMode = .byWordWrapping
        
        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        let card = UIView()
        card.backgroundColor =  UIColor(named: "Red2")?.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)) ?? .red
        card.layer.cornerRadius = 12
        card.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: card.topAnchor, constant: 8),
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -8),
            stack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -8)
        ])
        
        let screenWidth = UIScreen.main.bounds.width
        let sideMargins: CGFloat = 70
        let spacingBetweenCards: CGFloat = 12
        let numberOfCardsPerRow: CGFloat = 2
        
        let availableWidth = screenWidth - sideMargins - (spacingBetweenCards * (numberOfCardsPerRow - 1))
        let cardWidth = availableWidth / numberOfCardsPerRow
        
        NSLayoutConstraint.activate([
            card.widthAnchor.constraint(equalToConstant: cardWidth),
            card.heightAnchor.constraint(equalToConstant: 90)
        ])
        
        // Adding the gesture
        let tap = UITapGestureRecognizer(target: self, action: #selector(favoriteCardTapped(_:)))
        card.addGestureRecognizer(tap)
        card.isUserInteractionEnabled = true
        card.accessibilityLabel = title
        
        return card
    }
    
    
    // Açao aoclicar num card favorito
    @objc private func favoriteCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let cardView = gesture.view,
              let title = cardView.accessibilityLabel else { return }
        
        navigationItem.backButtonDisplayMode = .minimal
        
        
        let context = CoreDataManager.shared.context
        let request: NSFetchRequest<FavoriteActivity> = FavoriteActivity.fetchRequest()
        request.predicate = NSPredicate(format: "placeName == %@", title)
        
        do {
            if let activity = try context.fetch(request).first {
                let detailVC = FavoriteActivityViewController()
                detailVC.activityName = activity.name ?? "Atividade"
                detailVC.outline = activity.outline ?? "Sem descrição disponível."
                detailVC.imageName = activity.image ?? ""
                let backItem = UIBarButtonItem()
                backItem.accessibilityLabel = "Voltar para o perfil"
                navigationItem.backBarButtonItem = backItem

                navigationController?.pushViewController(detailVC, animated: true)
            }

        } catch {
            print("Erro ao buscar atividade favorita: \(error.localizedDescription)")
        }
    }
}

// Deals with the navigation and the image selection
extension ProfileViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[.originalImage] as? UIImage {
            profileImageView.image = selectedImage
            profileViewModel.updateProfileImage(image: selectedImage)
        }
        picker.dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupNavigationBarAppearance()
        visitViewModel.fetchVisits()
        renderCards()
        tabBarController?.tabBar.accessibilityLabel = "Menu de navegação inferior"
    }
    
}
