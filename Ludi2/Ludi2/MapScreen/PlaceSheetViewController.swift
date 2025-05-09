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

class ActivityPageViewController: UIViewController {
    let activity: Activity
    let pageIndex: Int

    init(activity: Activity, pageIndex: Int) {
        self.activity = activity
        self.pageIndex = pageIndex
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

class PlaceDetailViewController: UIViewController {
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
    
    private var titleLabel: UILabel = {
        let titlelbl = UILabel()
        titlelbl.numberOfLines = 0
        titlelbl.translatesAutoresizingMaskIntoConstraints = false
        titlelbl.font = .rounded(ofSize: 15, weight: .regular)
        titlelbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return titlelbl
    }()
    
    
    private var descriptionLabel: UILabel = {
        let desclbl = UILabel()
        desclbl.numberOfLines = 3
        desclbl.translatesAutoresizingMaskIntoConstraints = false
        desclbl.font = .rounded(ofSize: 13, weight: .regular)
        desclbl.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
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
        pc.pageIndicatorTintColor = .gray3
        pc.currentPageIndicatorTintColor = .green5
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
        guard let first = activityPages.first else { return }
                let vc = makePage(for: first, at: 0)
                pageViewController.setViewControllers([vc], direction: .forward, animated: false)
                pageControl.currentPage = 0
        
    }
    
    private func makePage(for activity: Activity, at index: Int) -> UIViewController {
//        let placeName = self.place.name
        let vc = ActivityPageViewController(activity: activity, pageIndex: index)
        vc.view.backgroundColor = .green1
        
    
            let heart = CustomButton(type: .custom)
            //            let config = UIImage.SymbolConfiguration(pointSize: 29, weight: .semibold)
            //
            let outline = UIImage(systemName: "heart")?.withTintColor(.green5, renderingMode: .alwaysOriginal)
            let filled  = UIImage(systemName: "heart.fill")?.withTintColor(.green5, renderingMode: .alwaysOriginal)
            
            heart.setImage(outline, for: .normal)
            heart.setImage(filled,  for: .selected)
            heart.translatesAutoresizingMaskIntoConstraints = false
            heart.backgroundColor = .systemBackground
        
        heart.isSelected = viewModel.isFavorited(
             activity: activity,
             placeName: place.name
           )
        
        heart.activity = activity
        heart.place = place.name
        heart.addTarget(self,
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
            descLabel.numberOfLines = 0
            descLabel.translatesAutoresizingMaskIntoConstraints = false

            do {
                // criação de um AttributedString a partir do markdown
                var attr = try AttributedString(
                    markdown: activity.description,
                    options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)
                )

                let customFont = UIFont.rounded(ofSize: 15, weight: .regular)
                attr.font = customFont

                descLabel.attributedText = NSAttributedString(attr)
            } catch {
                // Fallback:
                descLabel.font = UIFont.rounded(ofSize: 15, weight: .regular)
                descLabel.text = activity.description
            }

            return descLabel
        }()
        
        vc.view.addSubview(nameLabel)
        vc.view.addSubview(heart)
        vc.view.addSubview(descLabel)
        
        NSLayoutConstraint.activate([
            nameLabel.centerYAnchor.constraint(equalTo: heart.centerYAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: vc.view.leadingAnchor, constant: 16),
            nameLabel.trailingAnchor.constraint(equalTo: vc.view.trailingAnchor, constant: -8),
            
            heart.topAnchor.constraint(equalTo: vc.view.topAnchor, constant: 20),
            heart.trailingAnchor.constraint(equalTo: vc.view.trailingAnchor, constant: -16),
            heart.widthAnchor.constraint(equalToConstant: 23),
            heart.heightAnchor.constraint(equalToConstant: 23),
            
            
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
extension PlaceDetailViewController: UIPageViewControllerDataSource {
    func pageViewController(_ pvc: UIPageViewController,
                            viewControllerBefore viewController: UIViewController
    ) -> UIViewController? {
        guard let pageVC = viewController as? ActivityPageViewController,
              pageVC.pageIndex > 0
        else { return nil }
        return makePage(for: activityPages[pageVC.pageIndex - 1],
                        at: pageVC.pageIndex - 1)
    }

    func pageViewController(_ pvc: UIPageViewController,
                            viewControllerAfter viewController: UIViewController
    ) -> UIViewController? {
        guard let pageVC = viewController as? ActivityPageViewController,
              pageVC.pageIndex < activityPages.count - 1
        else { return nil }
        return makePage(for: activityPages[pageVC.pageIndex + 1],
                        at: pageVC.pageIndex + 1)
    }
}

// MARK: – UIPageViewControllerDelegate
extension PlaceDetailViewController: UIPageViewControllerDelegate {
    func pageViewController(_ pvc: UIPageViewController,
                            didFinishAnimating finished: Bool,
                            previousViewControllers: [UIViewController],
                            transitionCompleted completed: Bool) {
        guard completed,
              let pageVC = pvc.viewControllers?.first as? ActivityPageViewController
        else { return }
        pageControl.currentPage = pageVC.pageIndex
    }
}
