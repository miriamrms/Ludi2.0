//
//  OnboardingView.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 07/04/25.
//


import UIKit

class OnboardingViewController: UIViewController {
    
    private var viewModel: OnboardingViewModel
    var onNext: ((String) -> Void)?
    
    init(viewModel: OnboardingViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel = UILabel()
    private let imageView = UIImageView()
    private let messageLabel = UILabel()
    private let nextButton = UIButton(type: .system)
    private let pageControl = UIPageControl()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "Green2") ?? .systemGreen
        setupUI()
        setupConstraints()
        
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "Voltar", style: .plain, target: nil, action: nil)
        navigationController?.navigationBar.tintColor = UIColor(named: "Green5")
    }
    
    private func setupUI() {
//        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(contentView)
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
        
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.font = FontHelper.roundedFont(weight: .bold, size: 34)
        titleLabel.textColor = UIColor(named: "Green5") ?? .white
        titleLabel.text = viewModel.titleLines.joined(separator: "\n")
        titleLabel.adjustsFontForContentSizeCategory = true
        
        imageView.image = viewModel.image
        imageView.accessibilityLabel = viewModel.imageAltText
        imageView.contentMode = .scaleAspectFit
        
        messageLabel.text = viewModel.message
        messageLabel.font = FontHelper.roundedFont(textStyle: .body, weight: .medium, size: 15)
        messageLabel.textColor = UIColor(named: "Green5") ?? .white
        messageLabel.numberOfLines = 0
        messageLabel.textAlignment = .left
        messageLabel.adjustsFontForContentSizeCategory = true
        
        nextButton.setTitle("Próximo", for: .normal)
        nextButton.setTitleColor(UIColor(named: "Green2"), for: .normal)
        nextButton.titleLabel?.font = FontHelper.roundedFont(textStyle: .body, weight: .semibold, size: 17)
        nextButton.backgroundColor = UIColor(named: "Green5")
        nextButton.layer.cornerRadius = 10
        nextButton.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)
        
        pageControl.numberOfPages = viewModel.totalPages
        pageControl.currentPage = viewModel.currentPage
        pageControl.pageIndicatorTintColor = UIColor(named: "Green5")?.withAlphaComponent(0.3)
        pageControl.currentPageIndicatorTintColor = UIColor(named: "Green5") ?? .white
        pageControl.isUserInteractionEnabled = true
        
        [titleLabel, imageView, messageLabel, pageControl, nextButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        updateUI()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: view.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
//            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
            
        ])
        
        let screenHeight = UIScreen.main.bounds.height
        let heightMultiplier: CGFloat = screenHeight <= 700 ? 0.22 : 0.3

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: screenHeight * 0.01),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            // Imagem logo abaixo: 5% de espaço, altura 25% da tela
            imageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: screenHeight * 0.01),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            imageView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.85),
            imageView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.35),

            // Mensagem: 5% abaixo da imagem
            messageLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: screenHeight * 0.05),
            messageLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            // PageControl: 3% abaixo da mensagem
            pageControl.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: screenHeight * 0.03),
            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            // Botão: 5% abaixo do pageControl
            nextButton.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: screenHeight * 0.05),
            nextButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            nextButton.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.9),
            nextButton.heightAnchor.constraint(equalToConstant: 56),
            
            // ContentView bottom para scroll funcionar
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10)
            
        ])
    }
    
    private func updateUI() {
        titleLabel.text = viewModel.titleLines.joined(separator: "\n")
        imageView.image = viewModel.image
        imageView.accessibilityLabel = viewModel.imageAltText
        messageLabel.text = viewModel.message
        pageControl.currentPage = viewModel.currentPage
        pageControl.numberOfPages = viewModel.totalPages
    }
    
    @objc private func nextTapped() {
        onNext?(viewModel.nextPageIdentifier)
    }
}
