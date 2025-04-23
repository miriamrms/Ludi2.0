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
    
    init() {
        let tips = TipsDataService.food
        self.tips = tips
    }
}
