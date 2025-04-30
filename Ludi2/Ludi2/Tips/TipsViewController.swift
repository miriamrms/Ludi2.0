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
    
    lazy var type = tipsViewModel.type
    
    init(type: TipType) {
        self.tipsViewModel = TipsViewModel(type: type)
        self.contentView = TipsView(type: type, tipsViewModel: tipsViewModel)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        view = contentView
        view.backgroundColor = UIColor(named: "Green2")
        view.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        setupNavigationBar()
        setConstrains()
        tipsViewModel.didSelectTip = { [weak self] selectedTip in
            self?.openDetailedTip(for: selectedTip, and: self?.type)
        }
    }
    
    private func setConstrains() {
        contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 20).isActive = true
        contentView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor).isActive = true
    }
    
    private func openDetailedTip(for tip: Tip, and type: TipType?) {
        if let tipType = type{
            let vc = DetailedTipViewController(type: tipType, tip: tip)
            navigationItem.backButtonDisplayMode = .minimal
            navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    private func setupNavigationBar() {
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.titleTextAttributes = [
          .foregroundColor: UIColor(named: "Black") ?? .black
        ]
        navigationItem.title = type.rawValue
        navigationController?.navigationBar.tintColor = UIColor(named: "Black")
        navigationItem.titleView?.accessibilityLabel = "Título da tela: Perfil"
        navigationItem.rightBarButtonItem?.accessibilityLabel = ""
      }
    
}



#Preview {
    TipsViewController(type: .hygiene)
}

