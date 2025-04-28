//
//  DetailedTipListComponent.swift
//  Ludi2
//
//  Created by Miriam Mendes on 28/04/25.
//

import UIKit

class DetailedTipListComponent: UITableViewCell{
    
    static let identifier = "DetailedTipCell"
    
    private var hStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .horizontal
        variable.spacing = 12
        variable.alignment = .center
        variable.isUserInteractionEnabled = false
        variable.translatesAutoresizingMaskIntoConstraints = false
        
        variable.backgroundColor = UIColor(named: "White")
        
        //border
        variable.layer.borderWidth = 0.5
        variable.layer.borderColor = UIColor.yellow3.cgColor
        variable.layer.cornerRadius = 8
        
        return variable
    }()
    
    private var number: UILabel = {
        let variable = UILabel()
//        variable.numberOfLines = 0
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont(name: "SFProRounded-Bold", size: 32)
        variable.font = UIFont.boldSystemFont(ofSize: 32)
//        variable.backgroundColor = UIColor.black
        variable.setContentCompressionResistancePriority(.defaultHigh, for: .horizontal)
//        variable.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        return variable
    }()
    
    private var text: UILabel = {
        let variable = UILabel()
        variable.numberOfLines = 2
        variable.translatesAutoresizingMaskIntoConstraints = false
        variable.font = UIFont(name: "SFProRounded-Bold", size: 17)
        variable.font = UIFont.boldSystemFont(ofSize: 17)
        variable.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

//        variable.backgroundColor = UIColor.black
        return variable
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier )
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public func configure(with number: String, and label: String, and borderColor: String, and numberColor: String){
        self.hStack.layer.borderColor = UIColor(named: borderColor)?.cgColor
        self.number.text = number
        self.text.text = label
        self.number.textColor = UIColor(named: numberColor)
    }
    
    private func setupView(){
        hStack.addArrangedSubview(number)
        hStack.addArrangedSubview(text)
        hStack.isLayoutMarginsRelativeArrangement = true
        hStack.layoutMargins = UIEdgeInsets(top: 8, left: 32, bottom: 8, right: 22)
        contentView.addSubview(hStack)
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: contentView.topAnchor),
            hStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            hStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
    }
}

#Preview{
    DetailedTipViewController(type: .hygiene, tip: Tip(name: "Tip Teste", image: "tent", needs: ["sss"], description: ""))
}
