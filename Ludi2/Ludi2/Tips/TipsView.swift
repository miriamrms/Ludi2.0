//
//  TipsView.swift
//  Ludi2
//
//  Created by Miriam Mendes on 21/04/25.
//

import Foundation
import UIKit

class TipsView: UIView {
    
    let tipsViewModel: TipsViewModel
    lazy var arr: [Tip] = tipsViewModel.tips
    lazy var bgColor: String = tipsViewModel.bgColor
    
    lazy var tableView: UITableView = {
        let variable = UITableView()
        variable.allowsSelection = true
        variable.register(TipButtonView.self, forCellReuseIdentifier: TipButtonView.identifier )
        variable.backgroundColor = .clear
        variable.separatorStyle = .none
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    private var vStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .vertical
        variable.spacing = 18
        variable.distribution = .fillProportionally
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    init(type: TipType) {
        self.tipsViewModel = TipsViewModel(type: type)
        super.init(frame: .zero)
        backgroundColor = UIColor(named: "GreenLight1")
        setupTableView()
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: Setup UI
    
    private func setConstrains() {
        
        tableView.topAnchor.constraint(equalTo: self.topAnchor, constant: 24).isActive = true
        tableView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 20).isActive = true
        tableView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -20).isActive = true
        tableView.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
    }
    
    private func setupTableView(){
        backgroundColor = UIColor(named: "GreenLight1")
        addSubview(tableView)
        
        setConstrains()
    }
}


