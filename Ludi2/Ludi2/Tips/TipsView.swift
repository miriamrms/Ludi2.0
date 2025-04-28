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
    
    
    init(type: TipType, tipsViewModel: TipsViewModel) {
        self.tipsViewModel = tipsViewModel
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


extension TipsView:  UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: TipButtonView.identifier , for: indexPath) as? TipButtonView  else{
            fatalError("The table View could not dequeue a Custom CELL.")
        }
        
        let imageName = self.arr[indexPath.section].image
        let name = self.arr[indexPath.section].name
        let bgColor = self.bgColor
        cell.configure(with: imageName, and: name, and: bgColor)
        cell.backgroundColor = .clear
        cell.selectedBackgroundView = createSelectedBackgroundView()
        
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.arr.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        // your spacing
        return 18
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let footer = UIView()
        footer.backgroundColor = .clear
        footer.isOpaque = false
        return footer
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        // implementa aqui comportamento para seleção da linha
        print(arr[indexPath.section].name)
        
        tipsViewModel.selectTip(at: indexPath)
    }
    
    func createSelectedBackgroundView() -> UIView {
        let selectedView = UIView()
        selectedView.backgroundColor = UIColor.clear
        return selectedView
    }
}


