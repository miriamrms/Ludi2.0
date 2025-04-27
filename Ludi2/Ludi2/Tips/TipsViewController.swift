//
//  TipsViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation
import UIKit

class TipsViewController: UIViewController {
    
    let tipsViewModel: TipsViewModel
    private var contentView: TipsView
    
    
    init(type: TipType) {
        self.contentView = TipsView(type: type)
        self.tipsViewModel = TipsViewModel(type: type)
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
    
    @objc private func openDetailedTip() {
        //            let vc = DetailedTipViewController(type: type, tip: tip)
        //            navigationController?.pushViewController(vc, animated: true)
    }
}



//#Preview {
//    TipsViewController(type: .hygiene)
//}

