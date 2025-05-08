//
//  RoundedSquareView.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import UIKit

class RoundedGreenSquareView: UIView {
    
    // Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    // Setup the view with a green border and round corners
    private func setupView() {
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor(named: "Green1")?.cgColor
        self.layer.cornerRadius = 20

        self.backgroundColor = UIColor(named: "Green1")
        
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.1
        self.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.layer.shadowRadius = 8
        self.layer.masksToBounds = false
    }
}
