//
//  PlaceSheetViewController.swift
//  Ludi2
//
//  Created by Lívia Trindade on 17/04/25.
//

import UIKit

class PlaceDetailViewController: UIViewController {
  
  // MARK: – Propriedade pública para receber o Place
  var place: Place!
  
  // MARK: – Subviews da sheet
  private let imageView: UIImageView = {
    let iconim = UIImageView()
    iconim.contentMode = .scaleAspectFit
    iconim.clipsToBounds = true
    iconim.layer.cornerRadius = 8
    iconim.translatesAutoresizingMaskIntoConstraints = false
    return iconim
  }()
  
    private let titleLabel: UILabel = {
        let titlelbl = UILabel()

        // compatível com dynamic type
        let baseDesc = UIFontDescriptor
          .preferredFontDescriptor(withTextStyle: .headline)
        // sf pro rounded
        let roundedDesc = baseDesc.withDesign(.rounded) ?? baseDesc
        // define o weight
        let traits: [UIFontDescriptor.TraitKey: Any] = [
            .weight: UIFont.Weight.regular
        ]
        // adiciona o weight ao texto
        let roundedWithWeight = roundedDesc.addingAttributes([
          UIFontDescriptor.AttributeName.traits: traits
        ])
        titlelbl.font = UIFont(descriptor: roundedWithWeight, size: 15)

        titlelbl.numberOfLines = 0
        titlelbl.translatesAutoresizingMaskIntoConstraints = false
        return titlelbl
    }()
  
    private let descriptionLabel: UILabel = {
        let desclbl = UILabel()
        let baseDesc = UIFontDescriptor
          .preferredFontDescriptor(withTextStyle: .body)
        let roundedDesc = baseDesc.withDesign(.rounded) ?? baseDesc
        let traits: [UIFontDescriptor.TraitKey: Any] = [
          .weight: UIFont.Weight.regular
        ]
        let descWithWeight = roundedDesc.addingAttributes([
          UIFontDescriptor.AttributeName.traits: traits
        ])
        desclbl.font = UIFont(descriptor: descWithWeight, size: 13)
        desclbl.textColor = .secondaryLabel
        desclbl.numberOfLines = 0
        desclbl.translatesAutoresizingMaskIntoConstraints = false
        return desclbl
    }()
  
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .systemBackground
    
    setupViews()
    configure(with: place)
  }
  
  private func setupViews() {
    view.addSubview(imageView)
    view.addSubview(titleLabel)
    view.addSubview(descriptionLabel)
    
      NSLayoutConstraint.activate([
           // 1. imagem no topo à esquerda
           imageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
           imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
           imageView.widthAnchor.constraint(equalToConstant: 80),
           imageView.heightAnchor.constraint(equalToConstant: 80),
           
           // 2. título ao lado da imagem, alinhado ao topo da imageView
           titleLabel.topAnchor.constraint(equalTo: imageView.topAnchor),
           titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 12),
           titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
           
           // 3. descrição abaixo do título, também ao lado da imagem
           descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
           descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
           descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
           
           // 4. garante que a descrição não ultrapasse o fim da sheet
           descriptionLabel.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor, constant: -16)
         ])
       }
  
  private func configure(with place: Place) {
    titleLabel.text = place.name
    descriptionLabel.text = place.description
    imageView.image = UIImage(named: place.placeImage)
  }
  
}
