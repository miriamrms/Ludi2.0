//
//  TipsViewModel.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation
import UIKit

class TipsViewModel: ObservableObject{
    
    @Published var tips: [Tip]
    
    @Published var bgColor: String
    
    @Published var type: TipType
    
    var didSelectTip: ((Tip) -> Void)?
    
    var selectedTip: Tip?
    
    var didTapTip: ((String) -> Void)?
    
    init(type: TipType) {
        self.bgColor = type.bgColor
        self.type = type
        switch type {
        case .food:
            self.tips = TipsDataService.food
            
        case .hygiene:
            self.tips = TipsDataService.hygiene
            
        }
    }
    
    func tipButtonTapped(name: String) {
        didTapTip?(name) // Notifica quem estiver observando
    }
    
    func selectTip(at indexPath: IndexPath) {
        selectedTip = tips[indexPath.section]
        if let selectedTip = selectedTip{
            didSelectTip?(selectedTip)
        }
        
    }
    
    func tip(at indexPath: IndexPath) -> Tip {
        return tips[indexPath.section]
    }
    
}
