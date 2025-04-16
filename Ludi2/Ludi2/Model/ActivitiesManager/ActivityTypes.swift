//
//  ActivityTypes.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation


class Activitie{
    var name: String
    var description: String
    var image: String
    var types: [ActivityTypes]
    
    init(name: String, description: String, image: String, types: [ActivityTypes]) {
        self.name = name
        self.description = description
        self.image = image
        self.types = types
    }
}

enum ActivityTypes: String{
    case aprendizagem = "Aprendizagem"
    case alimentacao = "Alimentação"
    case sensorial = "Atividades Sensorial"
    case autonomia = "Autonomia"
    case criatividade = "Criatividade"
    case fisico = "Físico"
    case interacaoFisica = "Interação Social"
    case natureza = "Natureza"
    case seguranca = "Segrança"
    case relaxamento = "Relaxamento"
    
}


