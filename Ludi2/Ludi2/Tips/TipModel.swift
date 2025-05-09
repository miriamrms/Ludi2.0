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
    var imageAltText: String
    var needs: [String]
    var description: String
    
    init(name: String, image: String, imageAltText: String, needs: [String], description: String) {
        self.name = name
        self.image = image
        self.imageAltText = imageAltText
        self.needs = needs
        self.description = description
    }
}


enum TipType: String{
    case food = "Alimentação"
    case hygiene = "Higiene"
    
    var tipViewBgColor: String{
        switch self{
        case .food:
            return "Yellow1"
            
        case .hygiene:
            return "Blue1"
        }
    }
    
    var bgColor: String{
        switch self{
        case .food:
            return "Yellow2"
            
        case .hygiene:
            return "Blue2"
        }
    }
    
    var headerColor: String{
        switch self{
        case .food:
            return "Yellow3"
            
        case .hygiene:
            return "Blue3"
        }
    }
    
    var numberColor: String{
        switch self{
        case .food:
            return "Yellow4"
        case .hygiene:
            return "Blue4"
        }
    }
    
    var borderColor: String{
        switch self{
        case .food:
            return "Yellow5"
        case .hygiene:
            return "Blue5"
        }
    }
}
