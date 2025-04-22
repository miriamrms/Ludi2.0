//
//  TipsViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation
import UIKit

class TipsViewController: UIViewController {
    
    
    private var contentView = TipsView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view = contentView
        setConstrains()
        print("to abrindo")
    }
    
    private func setConstrains(){
        contentView.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
    }
    
}


//#Preview {
//    TipsViewController()
//}
