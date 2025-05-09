//
//  ChecklistCell.swift
//  Ludi2
//
//  Created by Keine Vitor de Santana on 21/04/25.
//


import UIKit

class ChecklistCell: UITableViewCell, UITextFieldDelegate {
    
    let checkbox = UIButton(type: .system)
    let textField = UITextField()
    var onTextCommitted: ((String) -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = UIColor(named: "Green1")
        backgroundColor = UIColor.clear
        
        checkbox.setImage(UIImage(systemName: "square"), for: .normal)
        checkbox.tintColor = UIColor(named: "Green4")
        checkbox.translatesAutoresizingMaskIntoConstraints = false
        
        textField.placeholder = "Escreva aqui..."
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.textColor = UIColor(named: "Green1")
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.delegate = self
        textField.backgroundColor = UIColor(named: "Green1")
        textField.isOpaque = false

        
        contentView.addSubview(checkbox)
        contentView.addSubview(textField)
        
        NSLayoutConstraint.activate([
            checkbox.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            checkbox.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            checkbox.widthAnchor.constraint(equalToConstant: 24),
            checkbox.heightAnchor.constraint(equalToConstant: 24),
            
            textField.leadingAnchor.constraint(equalTo: checkbox.trailingAnchor, constant: 12),
            textField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            textField.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            textField.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
        ])
        
        checkbox.addTarget(self, action: #selector(toggleCheckbox), for: .touchUpInside)
    }
    
    @objc private func toggleCheckbox() {
        let isSelected = checkbox.currentImage == UIImage(systemName: "checkmark.square")
        let imageName = isSelected ? "square" : "checkmark.square"
        checkbox.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        onTextCommitted?(textField.text ?? "")
        return true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

#Preview{
    ChecklistCell()
}
