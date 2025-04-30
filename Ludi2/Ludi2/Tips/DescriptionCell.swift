//
//  DescriptionCell.swift
//  Ludi2
//
//  Created by Miriam Mendes on 29/04/25.
//

import Foundation
import UIKit

class DescriptionCell: UITableViewCell{
    
    static let identifier = "DescriptionCell"
    
    //Description
    
    private var vStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .vertical
        variable.spacing = 12
        variable.alignment = .leading
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        
        variable.backgroundColor = UIColor(named: "White")
        
        //border
        variable.layer.borderWidth = 0.5
        variable.layer.borderColor = UIColor.yellow3.cgColor
        variable.layer.cornerRadius = 8
        
        return variable
    }()
    
    private var descriptionTitle: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.text = "O que fazer?"
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .rounded(ofSize: 20, weight: .medium)
        return variable
    }()
    
    lazy var descriptionText: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 0
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = .rounded(ofSize: 16, weight: .regular)
        return variable
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier )
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(with description: String, and borderColor: String){
        self.descriptionText.text = description
        self.vStack.layer.borderColor = UIColor(named: borderColor)?.cgColor
        self.descriptionText.textColor = UIColor(named: borderColor)
        self.descriptionTitle.textColor = UIColor(named: borderColor)
    }
    
    private func setupView(){
        vStack.isLayoutMarginsRelativeArrangement = true
        vStack.layoutMargins = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        vStack.addArrangedSubview(descriptionTitle)
        vStack.addArrangedSubview(descriptionText)
        contentView.addSubview(vStack)
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            vStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            vStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            vStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            vStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }
    
    
}

#Preview {
    DescriptionCell()
}


extension UIFont {
    class func rounded(ofSize size: CGFloat, weight: UIFont.Weight) -> UIFont {
        let systemFont = UIFont.systemFont(ofSize: size, weight: weight)
        let font: UIFont
        
        if let descriptor = systemFont.fontDescriptor.withDesign(.rounded) {
            font = UIFont(descriptor: descriptor, size: size)
        } else {
            font = systemFont
        }
        return font
    }
}
