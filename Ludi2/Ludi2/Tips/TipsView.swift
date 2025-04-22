//
//  TipsView.swift
//  Ludi2
//
//  Created by Miriam Mendes on 21/04/25.
//

import Foundation
import UIKit

class TipsView: UIView{
    
    let tipsViewModel = TipsViewModel()
//    
//    var tipTag: String = "Alimentação"
    
    lazy var arr: [Tip] = tipsViewModel.tips
    
    
    private lazy var tipButton: TipButtonView = {
        let variable = TipButtonView(tip: arr[0])
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    private var vStack: UIStackView = {
        let variable = UIStackView()
        variable.axis = .vertical
        variable.spacing = 18
        variable.distribution = .fillProportionally
        variable.translatesAutoresizingMaskIntoConstraints = false
        return variable
    }()
    
    init() {
        super.init(frame: .zero)
        backgroundColor = UIColor(named: "GreenLight1")
        addSubview(vStack)
        setButtonsList()
        setConstrains()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setConstrains(){
        
        vStack.topAnchor.constraint(equalTo: self.topAnchor, constant: 24).isActive = true
        vStack.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 36).isActive = true
        vStack.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -36).isActive = true
        vStack.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -24).isActive = true
        
    }
    
    private func setButtonsList(){
        for tip in arr{
            tipButton = TipButtonView(tip: tip)
            tipButton.translatesAutoresizingMaskIntoConstraints = false
            vStack.addArrangedSubview(tipButton)
        }
    }
}
