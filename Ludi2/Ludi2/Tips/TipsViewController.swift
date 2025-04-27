//
//  TipsViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation
import UIKit

class TipsViewController: UIViewController {
    
    private var contentView: TipsView

    init(type: TipType) {
        self.contentView = TipsView(type: type)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view = contentView
        setConstrains()
        print("to abrindo")
    }

    private func setConstrains() {
        contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor).isActive = true
           contentView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor).isActive = true
           contentView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor).isActive = true
           contentView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor).isActive = true
    }
    
//    @objc private func openDetailedTip(type: TipType, tip: Tip) {
//        let vc = DetailedTipViewController(type: type, tip: tip)
//        navigationController?.pushViewController(vc, animated: true)
//    }
}



#Preview {
    TipsViewController(type: .hygiene)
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
    }
    
    func createSelectedBackgroundView() -> UIView {
        let selectedView = UIView()
        selectedView.backgroundColor = UIColor.clear
        return selectedView
    }
}


