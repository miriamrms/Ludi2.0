//
//  CustomCell.swift
//  Ludi2
//
//  Created by Miriam Mendes on 07/05/25.
//

import Foundation
import UIKit

class FilterCells: UICollectionViewCell {
    
    static let identifier = "FilterCell"
    
    private var hStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .horizontal
        variable.spacing = 4
        variable.alignment = .center
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.backgroundColor = UIColor(named: "Green1")
        
        //border
        variable.layer.borderWidth = 0.5
        variable.layer.cornerRadius = 22
        variable.layer.borderColor = UIColor(named: "Green3")?.cgColor
        
        return variable
    }()
    
    private var buttonText: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .rounded(ofSize: 17, weight: .medium)
        return variable
    }()
    
    private var buttonImage: UIImageView = {
        let config = UIImage.SymbolConfiguration(pointSize: 20)
        let img = UIImage(systemName: "chevron.forward", withConfiguration: config)
        let variable = UIImageView(image: img)
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.contentMode = .scaleAspectFit
        variable.tintColor = UIColor(named: "Black")
        return variable
    }()
    
    private var testeView: UIView = {
        let variable = UIView()
        variable.backgroundColor = .clear
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(with text: String){
        self.buttonText.text = text
    }
    
    private func setupView(){
        hStack.isLayoutMarginsRelativeArrangement = true
        hStack.addArrangedSubview(buttonText)
        hStack.addArrangedSubview(buttonImage)
        hStack.layoutMargins = UIEdgeInsets(top: 12, left: 25, bottom: 12, right: 25)
        contentView.addSubview(hStack)
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            hStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            hStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            hStack.heightAnchor.constraint(equalToConstant: 44),
            hStack.widthAnchor.constraint(equalToConstant: 108),
            buttonImage.widthAnchor.constraint(equalToConstant: 20)
        ])
    }
}

#Preview {
    TypeCell()
}


class TypeCell: UICollectionViewCell {
    
    static let identifier = "TypeCell"
    
    var buttonText: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.backgroundColor = UIColor(named: "Orange1")
        variable.textAlignment = .center
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .rounded(ofSize: 17, weight: .medium)
        variable.layer.cornerRadius = 22
        variable.clipsToBounds = true
        return variable
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(with text: String, and bgColor: String){
        self.buttonText.text = text
        self.buttonText.backgroundColor = UIColor(named: bgColor)
    }
    
    private func setupView(){
//        buttonText.layoutMargins = UIEdgeInsets(top: 12, left: 25, bottom: 12, right: 25)
        contentView.addSubview(buttonText)
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            buttonText.topAnchor.constraint(equalTo: contentView.topAnchor),
            buttonText.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            buttonText.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            buttonText.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            buttonText.heightAnchor.constraint(equalToConstant: 44),
        ])
    }
}
