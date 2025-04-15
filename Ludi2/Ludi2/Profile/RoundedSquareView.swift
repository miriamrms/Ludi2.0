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
        self.layer.borderWidth = 2
        self.layer.borderColor = UIColor(named: "GreenLight2")?.cgColor
        self.layer.cornerRadius = 20
        self.clipsToBounds = true
        self.backgroundColor = UIColor(named: "GreenLight2")
    }
}
