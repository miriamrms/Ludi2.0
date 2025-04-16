//
//  ActivitiesDataService.swift
//  Ludi2
//
//  Created by Miriam Mendes on 15/04/25.
//

import Foundation
import MapKit

class ActivitiesDataService{
 
    let sensoryExploration = Activitie(name: "Exploração Sensorial", description: "", image: "", types: [.sensorial,.fisico,.natureza])
    
    let lightWalk = Activitie(name: "Caminhada Leve", description: "", image: "", types: [.sensorial,.fisico,.natureza])
    
    let playgroundVisit = Activitie(name: "Visita ao Playground Inclusivo", description: "", image: "", types: [.fisico, .sensorial,.interacaoFisica])
    
    let picnic = Activitie(name: "Piquenique", description: "", image: "", types: [.alimentacao,.relaxamento,.interacaoFisica])
    
    let bikeRide = Activitie(name: "Passeio de Bicicleta ou Triciclo", description: "", image: "", types: [.fisico,.natureza,.seguranca])
    
    let groundRelaxation = Activitie(name: "Relaxamento no Jardim", description: "", image: "", types: [.relaxamento,.natureza,.sensorial])
    
    let snackTents = Activitie(name: "Lanche nas Barracas do Parque", description: "", image: "", types: [.alimentacao,.interacaoFisica])
    
    let natureObservation = Activitie(name: "Observarção da Natureza", description: "", image: "", types: [.natureza,.aprendizagem,.sensorial])
    
    let creativeGames = Activitie(name: "Brincadeiras Criativas", description: "", image: "", types: [.criatividade,.sensorial,.autonomia])
    
    let physicalActivity = Activitie(name: "Atividade Física no Playground Principal", description: "", image: "", types: [.fisico,.interacaoFisica,.seguranca])
    
    let photoSession = Activitie(name: "Sessão de Fotos Divertidas", description: "", image: "", types: [.interacaoFisica, .criatividade])
    
    
    static let places: [Place] = [
        
        Place(name: "Ciclofaixa", description: "Pista pavimentada, com uma alta frequência de pessoas no final de semana, praticando skate, bicicleta ou patins.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Casinha", description: "Espaço com sombra perto da pista de skate. Bom para descansar ou fazer atividades criativas – use quando não tiver aula acontecendo.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Parque 1 - Adaptado", description: "Brinquedos adaptados para crianças com deficiência, próximos ao parque de metal.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Parque 2 - Aventura", description: "Área com mais movimento, brinquedos para crianças maiores e estrutura de metal. Atenção: os brinquedos podem esquentar e o local é bem aberto.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Parque 3 - Bebês", description: "Espaço para crianças pequenas, com brinquedos menores. Fica perto da pista de motocross e da igreja, podendo ser barulhento.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Parque 4 - Texturas", description: "Ideal para crianças pequenas, com brinquedos sensoriais. A área sul tem sombra para piqueniques, mas pode ser barulhenta.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Econúcleo", description: "Espaço calmo com sombra, jardim e mesas. Bom para lanches, relaxamento sensorial e atividades criativas em silêncio.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Gramado da Escultura", description: "Ótimo para piqueniques em área sombreada e tranquila. A grama e as folhas podem incomodar, e há sons de missa ao fundo.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Gramado da Casinha", description: "Gramado sombreado e calmo, ideal para piqueniques. Pode ficar agitado por causa da casinha, e a grama pode dificultar o acesso.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Bancos Coletivos", description: "Área tranquila com mesas e bancos, boa para criar. Mesmo com pessoas descansando, o ambiente é silencioso.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Quiosques de Comida", description: "Quiosques com opções naturais: frutas, água de coco, tapioca e sucos.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2)),
        
        Place(name: "Pista de Caminhada", description: "Pista pavimentada, usada para esportes leves. Fica mais movimentada nos finais de semana.", pinImage: "", activities: [], coorninates: CLLocationCoordinate2D(latitude: -1, longitude: -2))
    ]
    
}
