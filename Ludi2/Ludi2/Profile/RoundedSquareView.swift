//
//  RoundedSquareView.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 14/04/25.
//

import UIKit

import UIKit

class RoundedGreenSquareView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {
        backgroundColor = UIColor(named: "Green1") ?? .systemGreen
        layer.cornerRadius = 12
        
       
        layer.shadowColor = UIColor.shadow.cgColor
        layer.shadowOpacity = 0.12
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 12
        layer.masksToBounds = false


        layer.borderWidth = 0.5
        layer.borderColor = UIColor(named: "Green3")?.cgColor
    }
}

