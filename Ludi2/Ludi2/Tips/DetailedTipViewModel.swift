//
//  DetailedTipViewModel.swift
//  Ludi2
//
//  Created by Miriam Mendes on 27/04/25.
//

import Foundation
import UIKit

class DetailedTipViewModel: ObservableObject{
    
    @Published var tip: Tip
    
    @Published var type: TipType
    
    init(tip: Tip, type: TipType) {
        self.tip = tip
        self.type = type
    }
    
}
