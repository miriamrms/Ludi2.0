//
//  TipModel.swift
//  Ludi2
//
//  Created by Miriam Mendes on 17/04/25.
//

import Foundation

class Tip{
    var name: String
    var image: String
    var needs: [String]
    var description: String
    
    init(name: String, image: String, needs: [String], description: String) {
        self.name = name
        self.image = image
        self.needs = needs
        self.description = description
    }
}


enum TipType: String{
    case food = "Food"
    case hygiene = "Higiene"
    
    var bgColor: String{
        switch self{
        case .food:
            return "YellowLight2"
            
        case .hygiene:
            return "BlueLight2"
        }
    }
    
    var headerColor: String{
        switch self{
        case .food:
            return ""
            
        case .hygiene:
            return ""
        }
    }
    
    var numberColor: String{
        switch self{
        case .food:
            return ""
        case .hygiene:
            return ""
        }
    }
}
