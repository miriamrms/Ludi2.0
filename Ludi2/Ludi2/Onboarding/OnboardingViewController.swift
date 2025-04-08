//
//  OnboardingView.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 07/04/25.
//

import UIKit

class OnboardingViewController: UIViewController {
    
    private let viewModel: OnboardingViewModel
    var onNext: ((String) -> Void)?
    
    init(viewModel: OnboardingViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let titleLabel = UILabel()
    private let imageView = UIImageView()
    private let messageLabel = UILabel()
    private let nextButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "green1") ?? .systemGreen
        setupUI()
        setupConsraints()
    }
    
    //MARK: - UI Functions
    
    
    private func setupUI() {
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        titleLabel.textColor = UIColor(named: "green10") ?? .white
        titleLabel.text = viewModel.titleLines.joined(separator: "\n")
        
        imageView.image = viewModel.image
        imageView.contentMode = .scaleAspectFit
        
        messageLabel.text = viewModel.message
        messageLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        messageLabel.textColor = UIColor(named: "green10") ?? .white
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        
        nextButton.setTitle("Próximo", for: .normal)
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        nextButton.backgroundColor = UIColor(named: "orange6") ?? .systemOrange
        nextButton.layer.cornerRadius = 10
        nextButton.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)
        
        view.addSubview(titleLabel)
        view.addSubview(imageView)
        view.addSubview(messageLabel)
        view.addSubview(nextButton)
    }
    
    private func setupConsraints(){
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            imageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 329),
            imageView.heightAnchor.constraint(equalToConstant: 210),
            
            messageLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 30),
            messageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            nextButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextButton.widthAnchor.constraint(equalToConstant: 353),
            nextButton.heightAnchor.constraint(equalToConstant: 56),
        ])
    }
    
    @objc private func nextTapped() {
        onNext?(viewModel.nextPageIdentifier)
        
    }
}

#Preview{
    OnboardingViewController(viewModel: OnboardingViewModel(page: .init(title: "Teste", imageName: "", message: "", nextPageIdentifier: "")))
}
