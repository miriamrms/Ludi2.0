//
//  PlaceSheetViewController.swift
//  Ludi2
//
//  Created by Lívia Trindade on 17/04/25.
//

import UIKit

class CustomButton: UIButton {
    var activity: Activity?
    var place: String?
}

class PlaceDetailViewController: UIViewController, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    // MARK: – Propriedade pública para receber o Place
    var place: Place!
    
    let viewModel = PlaceSheetViewModel()
    
    // MARK: – Subviews da sheet
    private let imageView: UIImageView = {
        let iconim = UIImageView()
        iconim.contentMode = .scaleAspectFit
        iconim.clipsToBounds = true
        iconim.layer.cornerRadius = 8
        iconim.translatesAutoresizingMaskIntoConstraints = false
        return iconim
    }()
    
    private let titleLabel: UILabel = {
        let titlelbl = UILabel()
        
        // compatível com dynamic type
        let baseDesc = UIFontDescriptor
            .preferredFontDescriptor(withTextStyle: .headline)
        // sf pro rounded
        let roundedDesc = baseDesc.withDesign(.rounded) ?? baseDesc
        // define o weight
        let traits: [UIFontDescriptor.TraitKey: Any] = [
            .weight: UIFont.Weight.regular
        ]
        // adiciona o weight ao texto
        let roundedWithWeight = roundedDesc.addingAttributes([
            UIFontDescriptor.AttributeName.traits: traits
        ])
        titlelbl.font = UIFont(descriptor: roundedWithWeight, size: 15)
        titlelbl.textColor = .green5
        titlelbl.numberOfLines = 0
        titlelbl.translatesAutoresizingMaskIntoConstraints = false
        return titlelbl
    }()
    
    private let descriptionLabel: UILabel = {
        let desclbl = UILabel()
        let baseDesc = UIFontDescriptor
            .preferredFontDescriptor(withTextStyle: .body)
        let roundedDesc = baseDesc.withDesign(.rounded) ?? baseDesc
        let traits: [UIFontDescriptor.TraitKey: Any] = [
            .weight: UIFont.Weight.regular
        ]
        let descWithWeight = roundedDesc.addingAttributes([
            UIFontDescriptor.AttributeName.traits: traits
        ])
        desclbl.font = UIFont(descriptor: descWithWeight, size: 13)
        desclbl.textColor = .green5
        desclbl.numberOfLines = 3
        desclbl.translatesAutoresizingMaskIntoConstraints = false
        return desclbl
    }()
    
    private let dividerView: UIView = {
        let divider = UIView()
        divider.backgroundColor = .separator
        divider.translatesAutoresizingMaskIntoConstraints = false
        return divider
    }()
    
    // MARK: – Page Container
    private let pageContainerView: UIView = {
        let rect = UIView()
        rect.backgroundColor = .green1
        rect.layer.cornerRadius = 10
        rect.layer.masksToBounds = true
        rect.layer.borderWidth = 1.0 / UIScreen.main.scale
        rect.layer.borderColor = UIColor.green3.cgColor
        rect.translatesAutoresizingMaskIntoConstraints = false
        return rect
    }()
    
    // MARK: – UIPageViewController interno
    private lazy var pageViewController: UIPageViewController = {
        let pvc = UIPageViewController(
            transitionStyle: .scroll,
            navigationOrientation: .horizontal,
            options: nil
        )
        pvc.dataSource = self
        pvc.delegate   = self
        return pvc
    }()
    
    // MARK: – PageControl (“dots”)
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPage = 0
        pc.pageIndicatorTintColor = .lightGray
        pc.currentPageIndicatorTintColor = .darkGray
        pc.translatesAutoresizingMaskIntoConstraints = false
        return pc
    }()
    
    // MARK: – Dados das páginas
    private var activityPages: [Activity] {
        place.activities
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .green2
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .done,
            target: self,
            action: #selector(closeSheet)
        )
        setupViews()
        configure(with: place)
    }
    @objc private func closeSheet() {
        dismiss(animated: true)
    }
    
    private func setupViews() {
        view.addSubview(imageView)
        view.addSubview(titleLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(dividerView)
        view.addSubview(pageContainerView)
        //        view.addSubview(pageControl)
        pageContainerView.addSubview(pageControl)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 30),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            imageView.widthAnchor.constraint(equalToConstant: 60),
            imageView.heightAnchor.constraint(equalToConstant: 60),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            // nao deixa ultrapassar as bordas pos divider
            dividerView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            dividerView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            dividerView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            dividerView.heightAnchor.constraint(equalToConstant: 1.0 / UIScreen.main.scale),
            
            // pageContainerView:
            pageContainerView.topAnchor.constraint(equalTo: dividerView.bottomAnchor, constant: 25),
            pageContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pageContainerView.widthAnchor.constraint(equalToConstant: 353),
            pageContainerView.heightAnchor.constraint(equalToConstant: 289),
            
            // pageControl: dentro do container, acima do bottom
            pageControl.bottomAnchor.constraint(equalTo: pageContainerView.bottomAnchor, constant: -20),
            pageControl.centerXAnchor.constraint(equalTo: pageContainerView.centerXAnchor)
        ])
        
        // 3) embed do PageViewController dentro do container
        addChild(pageViewController)
        pageContainerView.addSubview(pageViewController.view)
        pageViewController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pageViewController.view.leadingAnchor.constraint(equalTo: pageContainerView.leadingAnchor),
            pageViewController.view.trailingAnchor.constraint(equalTo: pageContainerView.trailingAnchor),
            pageViewController.view.topAnchor.constraint(equalTo: pageContainerView.topAnchor),
            pageViewController.view.bottomAnchor.constraint(equalTo: pageControl.topAnchor, constant: -8)
        ])
        pageViewController.didMove(toParent: self)
    }
    
    private func configure(with place: Place) {
        titleLabel.text = place.name
        descriptionLabel.text = place.description
        imageView.image = UIImage(named: place.placeImage)
        pageControl.numberOfPages = activityPages.count
        
        // mostra a primeira página sem animação
        if let first = activityPages.first {
            let vc = makePage(for: first)
            pageViewController.setViewControllers([vc], direction: .forward, animated: false)
            pageControl.currentPage = 0
        }
    }
    
    private func makePage(for activity: Activity) -> UIViewController {
        let placeName = self.place.name
        let vc = UIViewController()
        vc.view.backgroundColor = .green1
        
        let heartButton: CustomButton = {
            let heart = CustomButton(type: .custom)
            //            let config = UIImage.SymbolConfiguration(pointSize: 29, weight: .semibold)
            //
            let outline = UIImage(systemName: "heart")?.withTintColor(.greenDark2, renderingMode: .alwaysOriginal)
            let filled  = UIImage(systemName: "heart.fill")?.withTintColor(.greenDark2, renderingMode: .alwaysOriginal)
            
            heart.setImage(outline, for: .normal)
            heart.setImage(filled,  for: .selected)
            //                heart.tintColor = .greenDark2
            heart.translatesAutoresizingMaskIntoConstraints = false
            heart.backgroundColor = .systemBackground
            return heart
        }()
        
        heartButton.activity = activity
        heartButton.place = placeName
        heartButton.addTarget(self,
                              action: #selector(heartButtonTapped(_:)),
                              for: .touchUpInside)
        
        
        let nameLabel: UILabel = {
            let nameLabel = UILabel()
            nameLabel.text = activity.name
            
            let baseFont = UIFont.systemFont(ofSize: 19, weight: .bold)
            if let roundedDesc = baseFont.fontDescriptor.withDesign(.rounded) {
                nameLabel.font = UIFont(descriptor: roundedDesc, size: 19)
            } else {
                // fallback caso não consiga o rounded
                nameLabel.font = baseFont
            }
            nameLabel.numberOfLines = 1
            nameLabel.translatesAutoresizingMaskIntoConstraints = false
            return nameLabel
        }()
        
        let descLabel: UILabel = {
            let descLabel = UILabel()
            
            //            descLabel.font = UIFont(descriptor: roundedWithWeight, size: 15)
            descLabel.numberOfLines = 0
            descLabel.translatesAutoresizingMaskIntoConstraints = false
            
            do {
                // cria um AttributedString a partir do Markdown
                var attr = try AttributedString(markdown: activity.description,
                                                options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace))
                // define a fonte base compatível com Dynamic Type
                attr.font = UIFont.preferredFont(forTextStyle: .body)
                // e converte para NSAttributedString no label
                descLabel.attributedText = NSAttributedString(attr)
            } catch {
                // fallback para texto simples
                descLabel.text = activity.description
            }
            return descLabel
        }()
        
        vc.view.addSubview(nameLabel)
        vc.view.addSubview(heartButton)
        vc.view.addSubview(descLabel)
        
        NSLayoutConstraint.activate([
            nameLabel.centerYAnchor.constraint(equalTo: heartButton.centerYAnchor),
            //            nameLabel.topAnchor.constraint(equalTo: vc.view.topAnchor, constant: 20),
            nameLabel.leadingAnchor.constraint(equalTo: vc.view.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: vc.view.trailingAnchor, constant: -8),
            
            heartButton.topAnchor.constraint(equalTo: vc.view.topAnchor, constant: 20),
            heartButton.trailingAnchor.constraint(equalTo: vc.view.trailingAnchor, constant: -16),
            heartButton.widthAnchor.constraint(equalToConstant: 23),
            heartButton.heightAnchor.constraint(equalToConstant: 23),
            
            
            descLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 22),
            descLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            descLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor)
        ])
        
        return vc
    }
    
    @objc private func heartButtonTapped(_ sender: CustomButton) {
        sender.isSelected.toggle()
        if let placeName = sender.place{
            if let activity = sender.activity{
                if sender.isSelected {
                    viewModel.saveActivity(activity: activity, placeName: placeName)
                    print("salvando")
                    print(activity)
                }
                else{
                    viewModel.deleteActivity(activity: activity, placeName: placeName)
                    print("deletando")
                    print(activity)
                }
            }
        }
    }
    
}

// MARK: – UIPageViewControllerDataSource
extension PlaceDetailViewController {
    func pageViewController(_ pvc: UIPageViewController,
                            viewControllerBefore viewController: UIViewController
    ) -> UIViewController? {
        guard let idx = viewControllerIndex(viewController),
              idx > 0 else { return nil }
        return makePage(for: activityPages[idx - 1])
    }
    
    func pageViewController(_ pvc: UIPageViewController,
                            viewControllerAfter viewController: UIViewController
    ) -> UIViewController? {
        guard let idx = viewControllerIndex(viewController),
              idx < activityPages.count - 1 else { return nil }
        return makePage(for: activityPages[idx + 1])
    }
    
    private func viewControllerIndex(_ vc: UIViewController) -> Int? {
        guard let name = (vc.view.subviews
            .compactMap { $0 as? UILabel }
            .first)?.text else { return nil }
        return activityPages.firstIndex { $0.name == name }
    }
}

// MARK: – UIPageViewControllerDelegate
extension PlaceDetailViewController {
    func pageViewController(_ pvc: UIPageViewController,
                            didFinishAnimating finished: Bool,
                            previousViewControllers: [UIViewController],
                            transitionCompleted completed: Bool) {
        guard completed,
              let currentVC = pvc.viewControllers?.first,
              let index = viewControllerIndex(currentVC)
        else { return }
        pageControl.currentPage = index
    }
}

