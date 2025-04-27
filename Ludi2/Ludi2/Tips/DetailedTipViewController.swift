//
//  TipDetailViewController.swift
//  Ludi2
//
//  Created by Miriam Mendes on 27/04/25.
//

import Foundation
import UIKit

class DetailedTipViewController: UIViewController {
    

    
    init(type: TipType, tip: Tip) {
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        print("to abrindo")
    }

    private func setConstrains() {
        
    }
}
