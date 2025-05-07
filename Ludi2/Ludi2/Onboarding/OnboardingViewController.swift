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
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.font = FontHelper.roundedFont(weight: .bold, size: 34)
        titleLabel.textColor = UIColor(named: "Green5") ?? .white
        titleLabel.text = viewModel.titleLines.joined(separator: "\n")
        
        imageView.image = viewModel.image
        imageView.accessibilityLabel = viewModel.imageAltText
        imageView.contentMode = .scaleAspectFill
        
        
        messageLabel.text = viewModel.message
        messageLabel.font = FontHelper.roundedFont(textStyle: .body, weight: .medium, size: 15)
        messageLabel.textColor = UIColor(named: "Green5") ?? .white
        messageLabel.numberOfLines = 0
        messageLabel.textAlignment = .left
        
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
        pageControl.isUserInteractionEnabled = false
        
        [titleLabel, imageView, messageLabel, pageControl, nextButton].forEach { view.addSubview($0) }
        
        updateUI()
    }
    
    private func setupConstraints() {
        [titleLabel, imageView, messageLabel, pageControl, nextButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            imageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 70),
            imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 329),
            imageView.heightAnchor.constraint(equalToConstant: 210),
            
            messageLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 80),
            messageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            pageControl.topAnchor.constraint(equalTo: nextButton.bottomAnchor, constant: -110),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            nextButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            nextButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextButton.widthAnchor.constraint(equalToConstant: 353),
            nextButton.heightAnchor.constraint(equalToConstant: 56),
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
