//
//  TipButtonView.swift
//  Ludi2
//
//  Created by Miriam Mendes on 21/04/25.
//

import Foundation
import UIKit

public class TipButtonView: UIView{
    
    private var button: UIButton = {
        let variable = UIButton()
        variable.heightAnchor.constraint(equalToConstant: 93.0).isActive = true
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    private var hStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .horizontal
        variable.spacing = 15
        variable.alignment = .center
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    private var image: UIImageView = {
        let variable = UIImageView()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.contentMode = .scaleAspectFit
        variable.widthAnchor.constraint(equalToConstant: 20).isActive = true
        variable.heightAnchor.constraint(equalToConstant: 20).isActive = true
        return variable
    }()
    
    private var text: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .systemFont(ofSize: 20)
        return variable
    }()
    
    init(tip: Tip) {
        super.init(frame: .zero)
        button.addTarget(self, action: #selector(actionButton), for: .touchUpInside)
        
        setupView()
        setConstraints()
        image.image = UIImage(named: tip.image)
        text.text = tip.name

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView(){
        backgroundColor = .white
        addComponents()
    }
    
    private func addComponents(){
        hStack.addArrangedSubview(image)
        hStack.addArrangedSubview(text)
        button.addSubview(hStack)
        addSubview(button)
    }
    
    private func setConstraints(){
        button.topAnchor.constraint(equalTo: self.topAnchor, constant: 24).isActive = true
        button.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 36).isActive = true
        button.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -36).isActive = true
        button.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -24).isActive = true
        
        hStack.leadingAnchor.constraint(equalTo: button.leadingAnchor, constant: 12).isActive = true
        hStack.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -12).isActive = true
        hStack.topAnchor.constraint(equalTo: button.topAnchor, constant: 8).isActive = true
        hStack.bottomAnchor.constraint(equalTo: button.bottomAnchor, constant: -8).isActive = true
        
    }
    
    @objc
    private func actionButton(){
        print("oi oio ioio")
    }
    
    
}
