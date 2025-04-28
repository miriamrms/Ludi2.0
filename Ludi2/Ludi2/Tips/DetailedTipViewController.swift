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
        print("to abrindo")
    }

    //MARK: Setup UI
    
    private func setupView(){
        view.backgroundColor = UIColor(named: type.tipViewBgColor)
        headerBg.addSubview(image)
        view.addSubview(headerBg)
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
            image.topAnchor.constraint(equalTo: headerBg.bottomAnchor, constant: -60)
            
        ])
    }
}

#Preview{
    DetailedTipViewController(type: .hygiene, tip: Tip(name: "Tip Teste", image: "tent", needs: [], description: ""))
}
