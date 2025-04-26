//
//  VisitViewCell.swift
//  Ludi2
//
//  Created by Raquel Ribeiro Hatem de Farias on 24/04/25.
//

import UIKit

class VisitCell: UITableViewCell {

    private let cardView = UIView()
    private let iconView = UIView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let dottedLine = CAShapeLayer()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupViews() {
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 8
        cardView.layer.borderWidth = 0.5
        cardView.layer.borderColor = UIColor.systemGray4.cgColor
        cardView.clipsToBounds = false
        contentView.addSubview(cardView)

        cardView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])


        iconView.layer.cornerRadius = 6
        iconView.translatesAutoresizingMaskIntoConstraints = false
        iconView.widthAnchor.constraint(equalToConstant: 24).isActive = true
        iconView.heightAnchor.constraint(equalToConstant: 24).isActive = true

        titleLabel.font = UIFont.boldSystemFont(ofSize: 16)
        subtitleLabel.font = UIFont.systemFont(ofSize: 14)
        subtitleLabel.textColor = .lightGray

        let labelStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        labelStack.axis = .vertical
        labelStack.spacing = 2

        let hStack = UIStackView(arrangedSubviews: [iconView, labelStack])
        hStack.axis = .horizontal
        hStack.spacing = 12
        hStack.alignment = .center

        cardView.addSubview(hStack)
        hStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 12),
            hStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 12),
            hStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -12),
            hStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])

        // Dotted line
        dottedLine.strokeColor = UIColor.systemGray3.cgColor
        dottedLine.lineWidth = 1
        cardView.layer.addSublayer(dottedLine)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let path = UIBezierPath()
        let y = cardView.bounds.maxY - 1
        path.move(to: CGPoint(x: 0, y: y))
        path.addLine(to: CGPoint(x: cardView.bounds.width, y: y))
        dottedLine.path = path.cgPath
        dottedLine.frame = cardView.bounds
    }
    
    func configureFavorite(placeName: String, activityName: String, color: UIColor, isFirst: Bool, isLast: Bool) {
        titleLabel.text = placeName
        subtitleLabel.text = activityName
        iconView.backgroundColor = color
        titleLabel.textColor = .black
        subtitleLabel.textColor = .lightGray

        // Corner radius logic
        if isFirst && isLast {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner,
                                            .layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else if isFirst {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        } else if isLast {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else {
            cardView.layer.cornerRadius = 0
        }

        // Hide dotted line if it's the last cell
        dottedLine.isHidden = isLast
    }


    func configure(day: String, date: String, month: String, color: UIColor, isPast: Bool, isFirst: Bool, isLast: Bool) {
        titleLabel.text = "\(day), \(date) de \(month.lowercased())"
        subtitleLabel.text = "Parque da Jaqueira"
        iconView.backgroundColor = isPast ? .gray : color
        titleLabel.textColor = isPast ? .gray : .black
        subtitleLabel.textColor = isPast ? .gray : .lightGray

        // Corner radius logic
        if isFirst && isLast {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner,
                                            .layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else if isFirst {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        } else if isLast {
            cardView.layer.cornerRadius = 12
            cardView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        } else {
            cardView.layer.cornerRadius = 0
        }

        // Hide line if it's the last cell
        dottedLine.isHidden = isLast
    }


}
