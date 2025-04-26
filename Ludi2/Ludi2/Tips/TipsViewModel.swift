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
    
    init(type: TipType) {
           switch type {
           case .food:
               self.tips = TipsDataService.food
           case .hygiene:
               self.tips = TipsDataService.hygiene
           }
    }
}
