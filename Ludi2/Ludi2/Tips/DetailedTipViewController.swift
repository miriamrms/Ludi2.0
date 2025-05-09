//
//  TipDetailViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 27/04/25.
//

import Foundation
import UIKit

class DetailedTipViewController: UIViewController {
    
    //MARK: Variables
    let detailedTipViewModel: DetailedTipViewModel
    lazy var type = detailedTipViewModel.type
    lazy var tip = detailedTipViewModel.tip
    
    //MARK: Components
    
    //Header
    lazy private var headerBg: UIView = {
        let variable = UIView()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.backgroundColor = UIColor(named: type.headerColor)
        variable.layer.cornerRadius = 20
        variable.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
        return variable
    }()
    
    lazy private var image: UIImageView = {
        let variable = UIImageView()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.image = UIImage(named: tip.image)
        variable.accessibilityLabel = tip.imageAltText
        variable.contentMode = .scaleAspectFit
        return variable
    }()
    
    //TableView
    lazy var tableViewTitle: UILabel = {
        let variable = UILabel()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.numberOfLines = 0
        variable.text = "O que precisa:"
        variable.font = .rounded(ofSize: 20, weight: .bold)
        variable.textColor = UIColor(named: type.borderColor)
        return variable
    }()
    
    var tableView: UITableView = {
        let variable = UITableView()
        variable.allowsSelection = true
        variable.register(DetailedTipListComponent.self, forCellReuseIdentifier: DetailedTipListComponent.identifier )
        variable.register(DescriptionCell.self, forCellReuseIdentifier: DescriptionCell.identifier )
        variable.backgroundColor = .clear
        variable.separatorStyle = .none
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    //MARK: Initializers
    init(type: TipType, tip: Tip) {
        self.detailedTipViewModel = DetailedTipViewModel(tip: tip, type: type)
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    //MARK: Setup UI
    
    private func setupView(){
        view.backgroundColor = UIColor(named: type.tipViewBgColor)
        headerBg.addSubview(image)
        view.addSubview(headerBg)
        view.addSubview(tableViewTitle)
        view.addSubview(tableView)
        setConstrains()
        setupNavigationBar()
    }
    
    private func setConstrains() {
        headerBg.translatesAutoresizingMaskIntoConstraints = false
        view.keyboardLayoutGuide.usesBottomSafeArea = false
        NSLayoutConstraint.activate([
            headerBg.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            headerBg.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            headerBg.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            headerBg.heightAnchor.constraint(equalToConstant: 187),
            
            image.widthAnchor.constraint(equalToConstant: 120),
            image.heightAnchor.constraint(equalToConstant: 120),
            image.centerXAnchor.constraint(equalTo: headerBg.centerXAnchor),
            image.topAnchor.constraint(equalTo: headerBg.bottomAnchor, constant: -60),
            
            tableViewTitle.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 18),
            tableViewTitle.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            tableViewTitle.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            tableView.topAnchor.constraint(equalTo: tableViewTitle.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func setupNavigationBar() {
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.title = tip.name
        navigationController?.navigationBar.tintColor = UIColor(named: "Black")
        navigationItem.titleView?.accessibilityLabel = ""
        navigationItem.rightBarButtonItem?.accessibilityLabel = ""
    }
    
}

#Preview{
    DetailedTipViewController(type: .hygiene, tip: Tip(name: "Tip Teste", image: "tent", imageAltText: "", needs: ["sss"], description: ""))
}

extension DetailedTipViewController:  UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let borderColor = self.type.borderColor
        let numberColor = self.type.numberColor
        
        if indexPath.section >= self.tip.needs.count {
            guard let descriptionCell = tableView.dequeueReusableCell(withIdentifier: DescriptionCell.identifier, for: indexPath) as? DescriptionCell  else{
                fatalError("The table View could not dequeue a Custom CELL.")
            }
            descriptionCell.backgroundColor = .clear
            descriptionCell.selectedBackgroundView = createSelectedBackgroundView()
            
            let description = self.tip.description
            descriptionCell.configure(with: description, and: borderColor)
            return descriptionCell
        }
        
        let number = String(indexPath.section + 1)
        let text = self.tip.needs[indexPath.section]
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: DetailedTipListComponent.identifier , for: indexPath) as? DetailedTipListComponent  else{
            fatalError("The table View could not dequeue a Custom CELL.")
        }
        
        cell.backgroundColor = .clear
        cell.selectedBackgroundView = createSelectedBackgroundView()
        
        cell.configure(with: number, and: text, and: borderColor, and: numberColor)
        
        return cell
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return (self.tip.needs.count + 1)
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 12
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let footer = UIView()
        footer.backgroundColor = .clear
        footer.isOpaque = false
        return footer
    }
    
    func createSelectedBackgroundView() -> UIView {
        let selectedView = UIView()
        selectedView.backgroundColor = UIColor.clear
        return selectedView
    }
}

