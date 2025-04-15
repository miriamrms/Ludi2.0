//
//  ProfileViewController.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//


//import UIKit
//import AVFoundation
//import Photos
//
//class ProfileViewController: UIViewController {
//
//    private let greenSquareView = RoundedGreenSquareView()
//    private let profileImageView = UIImageView()
//    private let imagePicker = UIImagePickerController()
//
//    let userModel = UserModel()
//    var userName: String = ""
//
//    private var visits = [(String, String, String)]() // Loaded from DB — allows unlimited entries // Data loaded from DB
//    private var favorites = [(String, String)]() // Loaded from DB — allows unlimited entries without duplicates // Data loaded from DB
//
//    private let visitsStack = UIStackView()
//    private let favoritesStack = UIStackView()
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = UIColor(named: "White") ?? .systemGreen
//
//        view.addSubview(greenSquareView)
//
//        if ProfileViewModel.shared == nil {
//            ProfileViewModel.initializeShared(user: userModel)
//        }
//
//        setupProfileImageView()
//        imagePicker.delegate = self
//
//        view.backgroundColor = .systemBackground
//        setupNameLabel()
//        setupGreenSquareContent()
//
//        greenSquareView.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            greenSquareView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            greenSquareView.topAnchor.constraint(equalTo: profileImageView.bottomAnchor, constant: -300),
//            greenSquareView.widthAnchor.constraint(equalToConstant: 405),
//            greenSquareView.heightAnchor.constraint(equalToConstant: 400)
//        ])
//    }
//
//    private let nameLabel = UILabel()
//
//    private func setupProfileImageView() {
//        view.addSubview(profileImageView)
//        profileImageView.translatesAutoresizingMaskIntoConstraints = false
//        profileImageView.contentMode = .scaleAspectFit
//        profileImageView.layer.cornerRadius = 60
//        profileImageView.clipsToBounds = true
//        profileImageView.isUserInteractionEnabled = true
//        profileImageView.tintColor = .white
//
//        if let image = ProfileViewModel.shared?.profileImage {
//            profileImageView.image = image
//        } else {
//            profileImageView.image = UIImage(systemName: "photo.circle.fill")
//        }
//
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(profileImageTapped))
//        profileImageView.addGestureRecognizer(tapGesture)
//
//        NSLayoutConstraint.activate([
//            profileImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            profileImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
//            profileImageView.widthAnchor.constraint(equalToConstant: 170),
//            profileImageView.heightAnchor.constraint(equalToConstant: 170)
//        ])
//    }
//
//    @objc private func profileImageTapped() {
//        checkPermissionsAndPresentOptions()
//    }
//
//    private func checkPermissionsAndPresentOptions() {
//        AVCaptureDevice.requestAccess(for: .video) { grantedCamera in
//            PHPhotoLibrary.requestAuthorization { status in
//                DispatchQueue.main.async {
//                    if grantedCamera && status == .authorized {
//                        self.showImageSourceOptions()
//                    } else {
//                        self.showPermissionAlert()
//                    }
//                }
//            }
//        }
//    }
//
//    private func showImageSourceOptions() {
//        let alert = UIAlertController(title: "Foto de Perfil", message: "Escolha uma opção", preferredStyle: .actionSheet)
//
//        if UIImagePickerController.isSourceTypeAvailable(.camera) {
//            alert.addAction(UIAlertAction(title: "Tirar foto", style: .default) { _ in
//                self.presentImagePicker(sourceType: .camera)
//            })
//        }
//
//        alert.addAction(UIAlertAction(title: "Escolher da galeria", style: .default) { _ in
//            self.presentImagePicker(sourceType: .photoLibrary)
//        })
//
//        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
//
//        present(alert, animated: true)
//    }
//
//    private func presentImagePicker(sourceType: UIImagePickerController.SourceType) {
//        imagePicker.sourceType = sourceType
//        present(imagePicker, animated: true)
//    }
//
//    private func showPermissionAlert() {
//        let alert = UIAlertController(
//            title: "Permissões necessárias",
//            message: "Conceda acesso à câmera e às fotos nas configurações para mudar sua foto de perfil.",
//            preferredStyle: .alert
//        )
//
//        alert.addAction(UIAlertAction(title: "Abrir Ajustes", style: .default) { _ in
//            guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else { return }
//            UIApplication.shared.open(settingsURL)
//        })
//
//        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
//        present(alert, animated: true)
//    }
//
//    private func setupNameLabel() {
//        view.addSubview(nameLabel)
//        nameLabel.translatesAutoresizingMaskIntoConstraints = false
//        nameLabel.font = UIFont.preferredFont(forTextStyle: .largeTitle)
//        nameLabel.textColor = .label
//        nameLabel.textAlignment = .center
//        nameLabel.adjustsFontForContentSizeCategory = true
//        nameLabel.numberOfLines = 0
//
//        let storedName = UserDefaults.standard.string(forKey: "userName") ?? ""
//        nameLabel.text = storedName.isEmpty ? "Olá!" : "\(storedName)"
//        nameLabel.accessibilityLabel = nameLabel.text
//
//        NSLayoutConstraint.activate([
//            nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 190),
//            nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            nameLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
//        ])
//    }
//
//    private func setupGreenSquareContent() {
//        let visitsTitleLabel = UILabel()
//        visitsTitleLabel.text = "Suas visitas"
//        visitsTitleLabel.font = .boldSystemFont(ofSize: 20)
//        visitsTitleLabel.textAlignment = .left
//
//        let favoritesTitleLabel = UILabel()
//        favoritesTitleLabel.text = "Atividades favoritas"
//        favoritesTitleLabel.font = .boldSystemFont(ofSize: 20)
//        favoritesTitleLabel.textAlignment = .left
//
//        visitsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
//        favoritesTitleLabel.translatesAutoresizingMaskIntoConstraints = false
//
//        view.addSubview(visitsTitleLabel)
//        view.addSubview(visitsStack)
//        view.addSubview(favoritesTitleLabel)
//        view.addSubview(favoritesStack)
//
//        visitsStack.axis = .horizontal
//        visitsStack.spacing = 10
//        visitsStack.distribution = .fillEqually
//        visitsStack.translatesAutoresizingMaskIntoConstraints = false
//
//        favoritesStack.axis = .horizontal
//        favoritesStack.spacing = 10
//        favoritesStack.distribution = .fillEqually
//        favoritesStack.translatesAutoresizingMaskIntoConstraints = false
//
//        NSLayoutConstraint.activate([
//            visitsTitleLabel.topAnchor.constraint(equalTo: greenSquareView.bottomAnchor, constant: 40),
//            visitsTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            visitsTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//
//            visitsStack.topAnchor.constraint(equalTo: visitsTitleLabel.bottomAnchor, constant: 8),
//            visitsStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            visitsStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            visitsStack.heightAnchor.constraint(equalToConstant: 120),
//
//            favoritesTitleLabel.topAnchor.constraint(equalTo: visitsStack.bottomAnchor, constant: 40),
//            favoritesTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            favoritesTitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//
//            favoritesStack.topAnchor.constraint(equalTo: favoritesTitleLabel.bottomAnchor, constant: 8),
//            favoritesStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            favoritesStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            favoritesStack.heightAnchor.constraint(equalToConstant: 130)
//        ])
//
//        renderCards()
//    }
//
//    private func renderCards() {
//        visitsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
//        favoritesStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
//
//        if visits.isEmpty {
//            visitsStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem visitas agendadas"))
//        } else {
//            for (day, date, month) in visits {
//                visitsStack.addArrangedSubview(makeVisitCard(day: day, date: date, month: month))
//            }
//        }
//
//        if favorites.isEmpty {
//            favoritesStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem atividades favoritadas"))
//        } else {
//            for (title, subtitle) in favorites {
//                let card = makeFavoriteCard(title: title, subtitle: subtitle)
//                favoritesStack.addArrangedSubview(card)
//            }
//        }
//    }
//
//    private func makeEmptyLabel(text: String) -> UIView {
//        let label = UILabel()
//        label.text = text
//        label.textAlignment = .center
//        label.numberOfLines = 0
//        label.backgroundColor = UIColor(named: "GreenLight2") ?? .systemGreen
//        label.layer.cornerRadius = 8
//        label.clipsToBounds = true
//        return label
//    }
//
//
//    private func makeVisitCard(day: String, date: String, month: String) -> UIView {
//        let stack = UIStackView()
//        stack.axis = .vertical
//        stack.alignment = .center
//
//        let dayLabel = UILabel()
//        dayLabel.text = day
//        dayLabel.font = .boldSystemFont(ofSize: 16)
//
//        let dateLabel = UILabel()
//        dateLabel.text = date
//
//        let monthLabel = UILabel()
//        monthLabel.text = month
//
//        [dayLabel, dateLabel, monthLabel].forEach { stack.addArrangedSubview($0) }
//
//        let card = UIView()
//        card.backgroundColor = UIColor(named: "GreenLight2") ?? .systemTeal
//
//        card.layer.cornerRadius = 10
//        card.translatesAutoresizingMaskIntoConstraints = false
//        card.widthAnchor.constraint(equalToConstant: 70).isActive = true
//        card.heightAnchor.constraint(equalToConstant: 90).isActive = true
//
//        card.addSubview(stack)
//        stack.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            stack.centerXAnchor.constraint(equalTo: card.centerXAnchor),
//            stack.centerYAnchor.constraint(equalTo: card.centerYAnchor)
//        ])
//
//        return card
//    }
//
//    private func makeFavoriteCard(title: String, subtitle: String) -> UIView {
//        let titleLabel = UILabel()
//        titleLabel.text = title
//        titleLabel.font = .boldSystemFont(ofSize: 14)
//
//        let subtitleLabel = UILabel()
//        subtitleLabel.text = subtitle
//        subtitleLabel.font = .systemFont(ofSize: 13)
//
//        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
//        stack.axis = .vertical
//        stack.spacing = 4
//
//        let card = UIView()
//        card.backgroundColor = .systemRed.withAlphaComponent(0.5)
//        card.layer.cornerRadius = 10
//        card.translatesAutoresizingMaskIntoConstraints = false
//        card.heightAnchor.constraint(equalToConstant: 60).isActive = true
//
//        card.addSubview(stack)
//        stack.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 10),
//            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -10),
//            stack.centerYAnchor.constraint(equalTo: card.centerYAnchor)
//        ])
//
//        let tap = UITapGestureRecognizer(target: self, action: #selector(favoriteTapped(_:)))
//        card.addGestureRecognizer(tap)
//        card.isUserInteractionEnabled = true
//        card.accessibilityLabel = title
//
//        return card
//    }
//
//    @objc private func favoriteTapped(_ gesture: UITapGestureRecognizer) {
//        guard let view = gesture.view, let title = view.accessibilityLabel else { return }
//
//        let alert = UIAlertController(title: "Deseja remover esta atividade?", message: title, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "Sim", style: .destructive, handler: { _ in
//            self.favorites.removeAll { $0.0 == title }
//            self.renderCards()
//        }))
//        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
//        present(alert, animated: true)
//    }
//}
//
//extension ProfileViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
//    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//        if let selectedImage = info[.originalImage] as? UIImage {
//            profileImageView.image = selectedImage
//            ProfileViewModel.shared?.updateProfileImage(selectedImage)
//        }
//        picker.dismiss(animated: true)
//    }
//
//    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//        picker.dismiss(animated: true)
//    }
//}

import UIKit
import AVFoundation
import Photos

class ProfileViewController: UIViewController {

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

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "White") ?? .systemGreen

        if ProfileViewModel.shared == nil {
            ProfileViewModel.initializeShared(user: userModel)
        }

        setupProfileImageView()
        imagePicker.delegate = self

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

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        let sideMargin: CGFloat = 20

        let isSmallScreen = screenHeight < 700
        let isLargeScreen = screenHeight > 800
        let profileImageSize = screenWidth * (isSmallScreen ? 0.35 : 0.42)
        
        greenSquareView.frame = CGRect(
            x: (screenWidth - 405) / 10,
            y: nameLabel.frame.maxY + (isSmallScreen ? -100 : -30),
            width: (screenWidth + 3),
            height: (screenHeight) * 2/5 + (isSmallScreen ? 40 : -10)
        )

       
            profileImageView.frame = CGRect(
                x: (screenWidth - profileImageSize) / 2,
                y: screenHeight * (isSmallScreen ? 0.04 : 0.07),
                width: profileImageSize,
                height: profileImageSize
            )

            nameLabel.frame = CGRect(
                x: sideMargin,
                y: profileImageView.frame.maxY + (isSmallScreen ? 5 : 10),
                width: screenWidth - 2 * sideMargin,
                height: screenHeight * 0.05
            )

        visitsTitleLabel.frame = CGRect(
            x: sideMargin,
            y: greenSquareView.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 24
        )

        visitsStack.frame = CGRect(
            x: sideMargin,
            y: visitsTitleLabel.frame.maxY + 8,
            width: screenWidth - 2 * sideMargin,
            height: 120
        )

        favoritesTitleLabel.frame = CGRect(
            x: sideMargin,
            y: visitsStack.frame.maxY + (isSmallScreen ? 20 : 40),
            width: screenWidth - 2 * sideMargin,
            height: 24
        )

        favoritesStack.frame = CGRect(
            x: sideMargin,
            y: favoritesTitleLabel.frame.maxY + 8,
            width: screenWidth - 2 * sideMargin,
            height: 130
        )
    }

    private func setupProfileImageView() {
        profileImageView.contentMode = .scaleAspectFit
        profileImageView.layer.cornerRadius = 85
        profileImageView.clipsToBounds = true
        profileImageView.isUserInteractionEnabled = true
        profileImageView.tintColor = .white

        profileImageView.image = ProfileViewModel.shared?.profileImage ?? UIImage(systemName: "photo.circle.fill")

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(profileImageTapped))
        profileImageView.addGestureRecognizer(tapGesture)
    }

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

    private func setupNameLabel() {
        nameLabel.font = UIFont.preferredFont(forTextStyle: .largeTitle)
        nameLabel.textColor = .label
        nameLabel.textAlignment = .center
        nameLabel.adjustsFontForContentSizeCategory = true
        nameLabel.numberOfLines = 0

        let storedName = UserDefaults.standard.string(forKey: "userName") ?? ""
        nameLabel.text = storedName.isEmpty ? "Olá!" : "\(storedName)"
        nameLabel.accessibilityLabel = nameLabel.text
    }

    private func setupGreenSquareContent() {
        visitsTitleLabel.text = "Suas visitas"
        visitsTitleLabel.font = .boldSystemFont(ofSize: 20)
        visitsTitleLabel.textAlignment = .left

        favoritesTitleLabel.text = "Atividades favoritas"
        favoritesTitleLabel.font = .boldSystemFont(ofSize: 20)
        favoritesTitleLabel.textAlignment = .left

        visitsStack.axis = .horizontal
        visitsStack.spacing = 10
        visitsStack.distribution = .fillEqually

        favoritesStack.axis = .horizontal
        favoritesStack.spacing = 10
        favoritesStack.distribution = .fillEqually
    }

    private func renderCards() {
        visitsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        favoritesStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        if visits.isEmpty {
            visitsStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem visitas agendadas"))
        } else {
            for (day, date, month) in visits {
                visitsStack.addArrangedSubview(makeVisitCard(day: day, date: date, month: month))
            }
        }

        if favorites.isEmpty {
            favoritesStack.addArrangedSubview(makeEmptyLabel(text: "Você ainda não tem atividades favoritadas"))
        } else {
            for (title, subtitle) in favorites {
                let card = makeFavoriteCard(title: title, subtitle: subtitle)
                favoritesStack.addArrangedSubview(card)
            }
        }
    }

    private func makeEmptyLabel(text: String) -> UIView {
        let label = UILabel()
        label.text = text
        label.textAlignment = .center
        label.numberOfLines = 0
        label.backgroundColor = UIColor(named: "GreenLight2") ?? .systemGreen
        label.layer.cornerRadius = 8
        label.clipsToBounds = true
        return label
    }

    private func makeVisitCard(day: String, date: String, month: String) -> UIView {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center

        let dayLabel = UILabel()
        dayLabel.text = day
        dayLabel.font = .boldSystemFont(ofSize: 16)

        let dateLabel = UILabel()
        dateLabel.text = date

        let monthLabel = UILabel()
        monthLabel.text = month

        [dayLabel, dateLabel, monthLabel].forEach { stack.addArrangedSubview($0) }

        let card = UIView()
        card.backgroundColor = UIColor(named: "GreenLight2") ?? .systemTeal
        card.layer.cornerRadius = 10
        card.translatesAutoresizingMaskIntoConstraints = false
        card.widthAnchor.constraint(equalToConstant: 70).isActive = true
        card.heightAnchor.constraint(equalToConstant: 90).isActive = true

        card.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: card.centerYAnchor)
        ])

        return card
    }

    private func makeFavoriteCard(title: String, subtitle: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .boldSystemFont(ofSize: 14)

        let subtitleLabel = UILabel()
        subtitleLabel.text = subtitle
        subtitleLabel.font = .systemFont(ofSize: 13)

        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 4

        let card = UIView()
        card.backgroundColor = .systemRed.withAlphaComponent(0.5)
        card.layer.cornerRadius = 10
        card.translatesAutoresizingMaskIntoConstraints = false
        card.heightAnchor.constraint(equalToConstant: 60).isActive = true

        card.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 10),
            stack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -10),
            stack.centerYAnchor.constraint(equalTo: card.centerYAnchor)
        ])

        let tap = UITapGestureRecognizer(target: self, action: #selector(favoriteTapped(_:)))
        card.addGestureRecognizer(tap)
        card.isUserInteractionEnabled = true
        card.accessibilityLabel = title

        return card
    }

    @objc private func favoriteTapped(_ gesture: UITapGestureRecognizer) {
        guard let view = gesture.view, let title = view.accessibilityLabel else { return }

        let alert = UIAlertController(title: "Deseja remover esta atividade?", message: title, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Sim", style: .destructive, handler: { _ in
            self.favorites.removeAll { $0.0 == title }
            self.renderCards()
        }))
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
}

extension ProfileViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[.originalImage] as? UIImage {
            profileImageView.image = selectedImage
            ProfileViewModel.shared?.updateProfileImage(selectedImage)
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}


#Preview {
    ProfileViewController()
}
