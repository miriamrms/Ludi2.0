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
        variable.contentMode = .scaleAspectFit
        return variable
    }()
    
    //TableView
    private var tableViewTitle: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.text = "O que precisa:"
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont.boldSystemFont(ofSize: 20)
        return variable
    }()
    
    var tableView: UITableView = {
        let variable = UITableView()
        variable.allowsSelection = true
        variable.register(DetailedTipListComponent.self, forCellReuseIdentifier: DetailedTipListComponent.identifier )
        variable.backgroundColor = .clear
        variable.separatorStyle = .none
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    //Description
    
    private var vStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .vertical
        variable.spacing = 12
        variable.alignment = .leading
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        
        variable.backgroundColor = UIColor(named: "White")
        
        //border
        variable.layer.borderWidth = 0.5
        variable.layer.borderColor = UIColor.yellow3.cgColor
        variable.layer.cornerRadius = 8
        
        return variable
    }()
    
    private var descriptionTitle: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.text = "O que fazer?"
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont.boldSystemFont(ofSize: 20)
        return variable
    }()
    
    lazy var descriptionText: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.text = tip.description
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont.boldSystemFont(ofSize: 20)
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
        vStack.addArrangedSubview(descriptionTitle)
        vStack.addArrangedSubview(descriptionText)
        view.addSubview(vStack)
        setConstrains()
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
            
            tableViewTitle.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 26),
            tableViewTitle.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            tableViewTitle.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            tableView.topAnchor.constraint(equalTo: tableViewTitle.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            vStack.topAnchor.constraint(equalTo: tableView.bottomAnchor, constant: 25),
            vStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            vStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            vStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

#Preview{
    DetailedTipViewController(type: .hygiene, tip: Tip(name: "Tip Teste", image: "tent", needs: ["sss"], description: ""))
}

extension DetailedTipViewController:  UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: DetailedTipListComponent.identifier , for: indexPath) as? DetailedTipListComponent  else{
            fatalError("The table View could not dequeue a Custom CELL.")
        }
        
        cell.backgroundColor = .clear
        cell.selectedBackgroundView = createSelectedBackgroundView()
        
        let number = String(indexPath.section + 1)
        let text = self.tip.needs[indexPath.section]
        let borderColor = self.type.borderColor
        let numberColor = self.type.numberColor
        cell.configure(with: number, and: text, and: borderColor, and: numberColor)
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.tip.needs.count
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

