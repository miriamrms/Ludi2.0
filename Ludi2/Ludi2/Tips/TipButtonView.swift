//
//  TipButtonView.swift
//  Ludi2
//
//  Created by Miriam Mendes on 21/04/25.
//

import Foundation
import UIKit

public class TipButtonView: UITableViewCell  {
    
    static let identifier = "CustomCell"
    
    private var hStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .horizontal
        variable.spacing = 15
        variable.alignment = .center
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        
        variable.backgroundColor = UIColor(named: "Green1")
        
        //border
        variable.layer.borderWidth = 1
        variable.layer.borderColor = UIColor.green3.cgColor
        variable.layer.cornerRadius = 8
        
        return variable
    }()
    
    private var backgroundImageView: UIView = {
        let variable = UIView()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.layer.cornerRadius = 8
        variable.clipsToBounds = true
        variable.overrideUserInterfaceStyle = .light
        return variable
    }()
    
    private var image: UIImageView = {
        let variable = UIImageView()
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.contentMode = .scaleAspectFit
        return variable
    }()
    
    private var text: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont(name: "SFProRounded-Bold", size: 20)
        return variable
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier )
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(with image: String, and label: String, and bgColor: String){
        self.image.image = UIImage(named: image)
        self.text.text = label
        self.backgroundImageView.backgroundColor = UIColor(named: bgColor)
    }
    
    private func setupView(){
        addComponents()
        setConstraints()
    }
    
    private func addComponents(){
        backgroundImageView.addSubview(image)
        hStack.addArrangedSubview(backgroundImageView)
        hStack.addArrangedSubview(text)
        hStack.isLayoutMarginsRelativeArrangement = true
        hStack.layoutMargins = UIEdgeInsets(top: 10, left: 13, bottom: 10, right: 13)
        contentView.addSubview(hStack)
    }
    
    private func setConstraints(){
        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            hStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            hStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            image.centerXAnchor.constraint(equalTo: backgroundImageView.centerXAnchor),
            image.centerYAnchor.constraint(equalTo: backgroundImageView.centerYAnchor),
            image.widthAnchor.constraint(equalToConstant: 62),
            image.heightAnchor.constraint(equalToConstant: 62),
            
            backgroundImageView.widthAnchor.constraint(equalToConstant: 80),
            backgroundImageView.heightAnchor.constraint(equalToConstant: 72)
            
        ])
    }
}


#Preview {
    TipButtonView()
}
